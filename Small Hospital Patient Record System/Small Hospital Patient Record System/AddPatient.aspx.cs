using System;
using System.Collections.Generic;
using System.Web.Script.Serialization;
using Small_Hospital_Patient_Record_System.Data_Layer;
using System.Linq;

namespace Small_Hospital_Patient_Record_System
{
    public partial class AddPatient : System.Web.UI.Page
    {
        private readonly DatabaseDB dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var hospitalCode = "SHP001";
                if (!string.IsNullOrWhiteSpace(hospitalCode))
                {
                    //dal.CreateDatabase(txtSearch_TextChanged);
                }

                // ✅ Check if PatientId was passed in QueryString
                if (int.TryParse(Request.QueryString["PatientId"], out int patientId))
                {
                    var patient = dal.GetPatientById(hospitalCode, patientId);
                    if (patient != null)
                    {
                        PopulateForm(patient);
                        hfPatientId.Value = patient.PatientId.ToString();
                    }
                }
            }
        }


        /// <summary>
        /// NEW: This event fires when the user searches for a patient.
        /// </summary>
        //protected void txtSearch_TextChanged(object sender, EventArgs e)
        //{
        //    string hospitalCode = Session["HospitalCode"] as string;
        //    string query = txtSearch.Text.Trim();

        //    if (string.IsNullOrEmpty(hospitalCode) || string.IsNullOrEmpty(query))
        //    {
        //        return;
        //    }

        //    // Search for the patient in the database
        //    PatientDto patient = dal.SearchAndGetLatestPatient(hospitalCode, query);

        //    if (patient != null)
        //    {
        //        // If found, fill the form with their data
        //        PopulateForm(patient);

        //        hfPatientId.Value = patient.PatientId.ToString();
        //    }

        //    else
        //    {
        //        // Optional: Alert the user if no patient was found
        //        Alert("Existing patient not found. Please enter details for a new patient.");
        //    }
        //}

        /// <summary>
        /// NEW: Helper method to fill form controls with patient data.
        /// </summary>
        private void PopulateForm(PatientDto p)
        {
            txtFullName.Text = p.Name;
            txtPhone.Text = p.Phone;
            txtAge.Text = p.Age.ToString();
            ddlGender.SelectedValue = p.Gender;
            txtHistory.Text = p.PastHistory;
            txtAllergies.Text = p.Allergies;
            txtDiagnosis.Text = p.Diagnosis;
        }


        // In AddPatient.aspx.cs
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                var hospitalCode = "SHP001";
                if (string.IsNullOrWhiteSpace(hospitalCode))
                    throw new Exception("Hospital session expired. Please login again.");

                // a) PatientId from hidden field (set on Page_Load for existing patients)
                int patientId = 0;
                int.TryParse(hfPatientId.Value, out patientId);

                // b) Build the patient DTO from the form (used for either insert OR update)
                var p = new PatientDto
                {
                    Name = txtFullName.Text.Trim(),
                    Phone = txtPhone.Text.Trim(),
                    Age = SafeInt(txtAge.Text) ?? 0,
                    Gender = ddlGender.SelectedValue,
                    PastHistory = txtHistory.Text.Trim(),
                    Allergies = txtAllergies.Text.Trim(),
                    Diagnosis = txtDiagnosis.Text.Trim(),
                    FollowUpDays = null
                };

                // Follow-up days (optional) → normalize to days
                int? followupValue = SafeInt(txtFollowUpValue.Text);
                if (followupValue.HasValue)
                {
                    string unit = ddlFollowUpUnit.SelectedValue; // "Days" or "Months"
                    p.FollowUpDays = (unit == "Months") ? followupValue.Value * 30 : followupValue.Value;
                }

                if (string.IsNullOrWhiteSpace(p.Name) || string.IsNullOrWhiteSpace(p.Phone))
                {
                    Alert("Name and Phone are required.");
                    return;
                }

                // >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                // STRICT BRANCHING: existing vs new patient
                // >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

                if (patientId > 0)
                {
                    // EXISTING PATIENT FLOW:
                    // 1) (Optional) update basic fields for the existing patient (if you want)
                    dal.InsertOrUpdatePatient(hospitalCode, patientId, p);

                    // 2) Add ONLY a new visit (prescription)
                }
                else
                {
                    // NEW PATIENT FLOW:
                    // 1) Insert a brand new patient
                    //    (OR reuse existing by phone if DAL chooses to do so; see Option B below)
                    patientId = dal.InsertOrUpdatePatient(hospitalCode, 0, p);
                }

                // Common: Insert prescription for this visit
                int? bpSys = null, bpDia = null;
                ParseBP(txtBP.Text, out bpSys, out bpDia);

                int prescriptionId = dal.InsertPrescription(
                    hospitalCode,
                    patientId,
                    DateTime.Today,                                  // Visit date (or use a control value)
                    bpSys, bpDia,
                    SafeInt(txtPulse.Text), SafeDecimal(txtWeight.Text),
                    BuildNotes(),
                    txtDiagnosis.Text.Trim(),
                    p.FollowUpDays,
                    txtOPD.Text.Trim(),
                     p.PastHistory,         // <= insert snapshot at visit time
    p.Allergies            // <= insert snapshot at visit time
                );

                // Save medicines
                var meds = DeserializeMeds(hfMedsJson.Value ?? "[]");
                foreach (var m in meds)
                {
                    bool mBefore = HasDose(m.DoseTimes, "M") && IsBefore(m.FoodTiming);
                    bool mAfter = HasDose(m.DoseTimes, "M") && IsAfter(m.FoodTiming);
                    bool aBefore = HasDose(m.DoseTimes, "A") && IsBefore(m.FoodTiming);
                    bool aAfter = HasDose(m.DoseTimes, "A") && IsAfter(m.FoodTiming);
                    bool nBefore = HasDose(m.DoseTimes, "N") && IsBefore(m.FoodTiming);
                    bool nAfter = HasDose(m.DoseTimes, "N") && IsAfter(m.FoodTiming);

                    dal.InsertPrescriptionItem(
                        hospitalCode, prescriptionId, m.MedName ?? m.MedType ?? "Medicine",
                        mBefore, mAfter, aBefore, aAfter, nBefore, nAfter, m.Days, BuildItemRemarks(m)
                    );
                }

                // Go directly to print
                Response.Redirect($"PriscriptionReport.aspx?PrescriptionId={prescriptionId}");
            }
            catch (Exception ex)
            {
                Alert("Error: " + ex.Message);
            }

            // (These extra free-text lines can be removed or kept if you still need them)
            var medFromText = txtMedName.Text?.Trim();
            var medFromDdl = Request["ddlMedName"]?.Trim();
            var chosenMed = string.IsNullOrEmpty(medFromDdl) ? medFromText : medFromDdl;
        }



        // ===== Helpers (rest of the file remains the same) =====

        protected void btnPrint_Click(object sender, EventArgs e)
        {
            Alert("Print flow not implemented yet.");
        }

        private string BuildNotes()
        {
            var notesParts = new List<string>();

            if (!string.IsNullOrWhiteSpace(txtSPO2.Text)) notesParts.Add($"SPO2: {txtSPO2.Text.Trim()}.");
            if (!string.IsNullOrWhiteSpace(txtTemp.Text)) notesParts.Add($"Temp: {txtTemp.Text.Trim()}°F.");
            if (!string.IsNullOrWhiteSpace(txtHeight.Text)) notesParts.Add($"Height: {txtHeight.Text.Trim()} cm.");
            if (!string.IsNullOrWhiteSpace(txtComplaints.Text)) notesParts.Add($"Complaints: {txtComplaints.Text.Trim()}");

            // Includes O/E and Quick Note
            if (!string.IsNullOrWhiteSpace(txtOE.Text)) notesParts.Add($"O/E: {txtOE.Text.Trim()}");
            if (!string.IsNullOrWhiteSpace(TextBox2.Text)) notesParts.Add($"Quick Note: {TextBox2.Text.Trim()}");

            if (!string.IsNullOrWhiteSpace(txtInvestigations.Text)) notesParts.Add($"Investigations: {txtInvestigations.Text.Trim()}");
            if (!string.IsNullOrWhiteSpace(txtSuggestions.Text)) notesParts.Add($"Suggestions: {txtSuggestions.Text.Trim()}");

            return string.Join(" \n", notesParts);
        }

        private void Alert(string msg) =>
            ClientScript.RegisterStartupScript(GetType(), "msg", $"alert('{msg.Replace("'", "’")}');", true);

        private static int? SafeInt(string s)
        {
            if (int.TryParse((s ?? "").Trim(), out int v)) return v;
            return null;
        }

        private static decimal? SafeDecimal(string s)
        {
            if (decimal.TryParse((s ?? "").Trim(), out decimal v)) return v;
            return null;
        }

        private static void ParseBP(string bpText, out int? sys, out int? dia)
        {
            sys = dia = null;
            var parts = (bpText ?? "").Split(new[] { '/' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length == 2 && int.TryParse(parts[0], out int s) && int.TryParse(parts[1], out int d))
            {
                sys = s;
                dia = d;
            }
        }

        private static List<ClientMed> DeserializeMeds(string json)
        {
            try
            {
                return new JavaScriptSerializer().Deserialize<List<ClientMed>>(json ?? "") ?? new List<ClientMed>();
            }
            catch { return new List<ClientMed>(); }
        }

        private static bool HasDose(string doseTimes, string letter) => (doseTimes ?? "").ToUpperInvariant().Contains(letter);
        private static bool IsBefore(string food) => string.Equals(food, "Before", StringComparison.OrdinalIgnoreCase);
        private static bool IsAfter(string food) => string.Equals(food, "After", StringComparison.OrdinalIgnoreCase);

        private static string BuildItemRemarks(ClientMed m)
        {
            var parts = new List<string>();
            if (!string.IsNullOrWhiteSpace(m.MedType)) parts.Add(m.MedType);
            if (m.Quantity > 0) parts.Add("Qty: " + m.Quantity);
            if (!string.IsNullOrWhiteSpace(m.PresetNote)) parts.Add(m.PresetNote);
            return string.Join(" | ", parts);
        }

        private class ClientMed
        {
            public string MedName { get; set; }
            public string MedType { get; set; }
            public string DoseTimes { get; set; }
            public string FoodTiming { get; set; }
            public int Quantity { get; set; }
            public string PresetNote { get; set; }
            public int? Days { get; set; }
        }
    }
}