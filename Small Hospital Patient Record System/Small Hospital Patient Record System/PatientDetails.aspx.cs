using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;
using Small_Hospital_Patient_Record_System.Data_Layer;


namespace Small_Hospital_Patient_Record_System
{
    public class PrescriptionHistory
    {
        public int PrescriptionId { get; set; }
        public string PatientId { get; set; }
        public string PatientName { get; set; }
        public DateTime VisitDate { get; set; }
        public string BP { get; set; }
        public string Pulse { get; set; }
        public string Weight { get; set; }
        public string SPO2 { get; set; }
        public string Temperature { get; set; }
        public string Height { get; set; }
        public string Complaints { get; set; }
        public string PastHistory { get; set; }
        public string Allergies { get; set; }
        public string Investigations { get; set; }
        public string Suggestions { get; set; }
        public List<MedicineItem> Medicines { get; set; }

        public string SystemicExamination { get; set; }
        public string QuickNote { get; set; }
        public string Diagnosis { get; set; }
        public string OPDMedicine { get; set; }
        public string FollowUp { get; set; }

        public PrescriptionHistory() => Medicines = new List<MedicineItem>();
    }

    public class MedicineItem
    {
        public string DrugName { get; set; }
        public string Dosage { get; set; }
        public string Timing { get; set; }
        public string PresetNote { get; set; }
    }

    public partial class PatientDetails : System.Web.UI.Page
    {
        private readonly DatabaseDB dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPatientData();
            }
            // Use the patientId from the query string
            if (int.TryParse(Request.QueryString["id"], out int patientId))
            {
                var btn = (LinkButton)FindControl("btnAddVisit");
                if (btn != null) btn.CommandArgument = patientId.ToString();
            }
        }
        public void UpdateMissingPrescriptionData(int patientId)
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode))
            {
                throw new Exception("Hospital session expired. Please log in again.");
            }

            string connectionString = BuildConnectionString(hospitalCode);

            using (var con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();

                    // Fetch missing data from Patients table
                    string patientSql = @"
            SELECT PastHistory, Allergies 
            FROM dbo.Patients 
            WHERE PatientId = @PatientId";

                    string patientPastHistory = null;
                    string patientAllergies = null;

                    using (var cmd = new SqlCommand(patientSql, con))
                    {
                        cmd.Parameters.AddWithValue("@PatientId", patientId);
                        using (var reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                patientPastHistory = GetString(reader, "PastHistory", null);
                                patientAllergies = GetString(reader, "Allergies", null);
                            }
                        }
                    }

                    // If there is missing data, update the Prescriptions table
                    if (!string.IsNullOrEmpty(patientPastHistory) || !string.IsNullOrEmpty(patientAllergies))
                    {
                        string updateSql = @"
                UPDATE dbo.Prescriptions 
                SET PastHistory = @PastHistory, Allergies = @Allergies
                WHERE PatientId = @PatientId AND (PastHistory IS NULL OR Allergies IS NULL)";

                        using (var cmd = new SqlCommand(updateSql, con))
                        {
                            cmd.Parameters.AddWithValue("@PatientId", patientId);
                            cmd.Parameters.AddWithValue("@PastHistory", string.IsNullOrEmpty(patientPastHistory) ? (object)DBNull.Value : patientPastHistory);
                            cmd.Parameters.AddWithValue("@Allergies", string.IsNullOrEmpty(patientAllergies) ? (object)DBNull.Value : patientAllergies);

                            int rowsAffected = cmd.ExecuteNonQuery();
                            Console.WriteLine($"{rowsAffected} prescription records updated.");
                        }
                    }
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error during update: " + ex.Message);
                }
            }
        }
        protected void AddVisit_Click(object sender, CommandEventArgs e)
        {
            try
            {
                int patientId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect($"AddPatient.aspx?PatientId={patientId}");
                // Call the update method to ensure missing data is populated
                UpdateMissingPrescriptionData(patientId);
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }



        private void LoadPatientData()
        {
            // Fetch PatientId from query string and validate
            string patientIdStr = Request.QueryString["id"];
            Console.WriteLine("Patient ID from query string: " + patientIdStr);  // Debugging step

            if (!int.TryParse(patientIdStr, out int patientId))
            {
                ShowError("Invalid Patient ID.");
                return;
            }

            // Fetch the hospital code from session
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode))
            {
                ShowError("Session expired. Please log in again.");
                return;
            }

            // Build connection string for the database
            string connectionString = BuildConnectionString(hospitalCode);

            using (var con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();

                    // Fetch patient details (name, age, gender, phone, past history, allergies, etc.)
                    string patientSql = @"
            SELECT Name, Age, Gender, Phone, PastHistory, Allergies, Diagnosis
            FROM dbo.Patients
            WHERE PatientId = @PatientId";

                    string patientPastHistory = null;
                    string patientAllergies = null;
                    string patientDiagnosis = null;

                    using (var cmd = new SqlCommand(patientSql, con))
                    {
                        cmd.Parameters.AddWithValue("@PatientId", patientId);
                        using (var reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                litPatientName.Text = GetString(reader, "Name");
                                litAge.Text = $"{GetString(reader, "Age")} years";
                                litGender.Text = GetString(reader, "Gender");
                                litPhone.Text = GetString(reader, "Phone");

                                patientPastHistory = GetString(reader, "PastHistory", "No past history recorded.");
                                patientAllergies = GetString(reader, "Allergies", "No allergies recorded.");
                                patientDiagnosis = GetString(reader, "Diagnosis", "—");


                                pnlPatientDetails.Visible = true;
                            }
                            else
                            {
                                ShowError("Patient not found.");
                                return;
                            }
                        }
                    }

                    // Fetch prescription history from Prescriptions table (with LEFT JOIN to PrescriptionItems table)
                    string historySql = @"
            SELECT 
                p.PrescriptionId, p.VisitDate, p.BP_Sys, p.BP_Dia, p.Pulse, p.Weight, p.Notes,
                p.Diagnosis AS PrescDiagnosis, p.FollowUpDays, p.OPDMedicine,
                p.PastHistory, p.Allergies,
                pi.DrugName, pi.MorningBefore, pi.MorningAfter, 
                pi.AfternoonBefore, pi.AfternoonAfter, 
                pi.NightBefore, pi.NightAfter, 
                pi.Remarks
            FROM dbo.Prescriptions p
            LEFT JOIN dbo.PrescriptionItems pi ON p.PrescriptionId = pi.PrescriptionId
            WHERE p.PatientId = @PatientId
            ORDER BY p.VisitDate DESC, pi.ItemId DESC;";

                    var prescriptions = new Dictionary<int, PrescriptionHistory>();

                    using (var cmd = new SqlCommand(historySql, con))
                    {
                        cmd.Parameters.AddWithValue("@PatientId", patientId);
                        using (var reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                int pId = Convert.ToInt32(reader["PrescriptionId"]);
                                if (!prescriptions.ContainsKey(pId))
                                {
                                    // Read prescription-level values (may be null/empty)
                                    var prescPastHistory = GetString(reader, "PastHistory", null);
                                    var prescAllergies = GetString(reader, "Allergies", null);

                                    int? prescFollowUpDays = null;
                                    if (reader["FollowUpDays"] != DBNull.Value)
                                        prescFollowUpDays = Convert.ToInt32(reader["FollowUpDays"]);

                                    var historyItem = new PrescriptionHistory
                                    {
                                        PrescriptionId = pId,
                                        PatientId = patientId.ToString(),
                                        VisitDate = Convert.ToDateTime(reader["VisitDate"]),
                                        BP = $"{GetString(reader, "BP_Sys", "N/A")}/{GetString(reader, "BP_Dia", "N/A")}",
                                        Pulse = GetString(reader, "Pulse", "N/A"),
                                        Weight = GetString(reader, "Weight", "N/A"),
                                        Diagnosis = FirstNonEmpty(GetString(reader, "PrescDiagnosis", null), patientDiagnosis),
                                        OPDMedicine = GetString(reader, "OPDMedicine", "—"),
                                        FollowUp = prescFollowUpDays.HasValue
                                            ? $"{prescFollowUpDays.Value} day{(prescFollowUpDays.Value == 1 ? "" : "s")}"
                                            : "—",

                                        PastHistory = FirstNonEmpty(prescPastHistory, patientPastHistory, "No past history recorded."),
                                        Allergies = FirstNonEmpty(prescAllergies, patientAllergies, "No allergies recorded."),
                                    };

                                    var beforeNotesPast = historyItem.PastHistory;
                                    var beforeNotesAllg = historyItem.Allergies;

                                    ParseNotesField(historyItem, GetString(reader, "Notes"));

                                    historyItem.PastHistory = FirstNonEmpty(historyItem.PastHistory, beforeNotesPast);
                                    historyItem.Allergies = FirstNonEmpty(historyItem.Allergies, beforeNotesAllg);

                                    prescriptions[pId] = historyItem;
                                }

                                // Add medicine items if they exist
                                if (reader["DrugName"] != DBNull.Value)
                                    prescriptions[pId].Medicines.Add(FormatMedicine(reader));
                            }
                        }
                    }

                    // Bind prescription history data to the UI
                    var historyList = prescriptions.Values.ToList();
                    if (historyList.Any())
                    {
                        rptHistory.DataSource = historyList;
                        rptHistory.DataBind();
                    }
                    else
                    {
                        pnlNoVisits.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    ShowError("An error occurred: " + ex.Message);
                }
            }
        }
        private static string FirstNonEmpty(params string[] vals)
        {
            foreach (var v in vals)
                if (!string.IsNullOrWhiteSpace(v)) return v;
            return null;
        }


        private void ParseNotesField(PrescriptionHistory historyItem, string notes)
        {
            if (string.IsNullOrWhiteSpace(notes)) return;

            historyItem.SPO2 = ExtractValue(notes, "SPO2", "N/A");
            historyItem.Temperature = ExtractValue(notes, "Temp", ExtractValue(notes, "Temperature", "N/A"));
            historyItem.Height = ExtractValue(notes, "Height", "N/A");
            historyItem.Complaints = ExtractValue(notes, "Complaints", "No complaints recorded.");
            historyItem.PastHistory = ExtractValue(notes, "Past", ExtractValue(notes, "Past History", historyItem.PastHistory));
            historyItem.Allergies = ExtractValue(notes, "Allergies", historyItem.Allergies ?? "No allergies recorded.");
            historyItem.Investigations = ExtractValue(notes, "Investigations", "No investigations recorded.");
            historyItem.Suggestions = ExtractValue(notes, "Suggestions", "No suggestions recorded.");
            historyItem.SystemicExamination = ExtractValue(notes, "O/E", ExtractValue(notes, "OE", ExtractValue(notes, "Systemic Examination", "—")));
            historyItem.QuickNote = ExtractValue(notes, "Quick Note", ExtractValue(notes, "Quick", "—"));
            historyItem.Diagnosis = ExtractValue(notes, "Diagnosis", historyItem.Diagnosis ?? "—");
            historyItem.FollowUp = ExtractFollowUp(notes) ?? historyItem.FollowUp ?? "—";
        }

        private string ExtractValue(string text, string key, string defaultValue)
        {
            string pattern = $@"{Regex.Escape(key)}\s*:\s*(.*?)(?=\s*(?:SPO2:|Temp:|Height:|Complaints:|Past:|Allergies:|Investigations:|Suggestions:|O/E:|Quick Note:|Diagnosis:|FollowUp:)|$)";
            var match = Regex.Match(text, pattern, RegexOptions.IgnoreCase | RegexOptions.Singleline);
            if (match.Success)
            {
                var value = match.Groups[1].Value.Trim();
                return string.IsNullOrWhiteSpace(value) ? defaultValue : value.TrimEnd('.', ',');
            }
            return defaultValue;
        }

        private string ExtractFollowUp(string text)
        {
            var m = Regex.Match(text, @"Follow[\s\-]?Up\s*:\s*(.+)$", RegexOptions.IgnoreCase | RegexOptions.Multiline);
            if (!m.Success) return null;

            string raw = m.Groups[1].Value.Trim();
            var mMd = Regex.Match(raw, @"(?:(\d+)\s*month[s]?)?\s*(?:(\d+)\s*day[s]?)?", RegexOptions.IgnoreCase);
            if (mMd.Success && (mMd.Groups[1].Success || mMd.Groups[2].Success))
            {
                var parts = new List<string>();
                if (mMd.Groups[1].Success) parts.Add(mMd.Groups[1].Value + " month" + (mMd.Groups[1].Value == "1" ? "" : "s"));
                if (mMd.Groups[2].Success) parts.Add(mMd.Groups[2].Value + " day" + (mMd.Groups[2].Value == "1" ? "" : "s"));
                return string.Join(" ", parts);
            }
            var md = Regex.Match(raw, @"(\d+)\s*day[s]?", RegexOptions.IgnoreCase);
            if (md.Success) return md.Groups[1].Value + " day" + (md.Groups[1].Value == "1" ? "" : "s");
            var mm = Regex.Match(raw, @"(\d+)\s*month[s]?", RegexOptions.IgnoreCase);
            if (mm.Success) return mm.Groups[1].Value + " month" + (mm.Groups[1].Value == "1" ? "" : "s");
            return raw;
        }

        private string GetString(IDataRecord reader, string columnName, string defaultValue = "")
        {
            object value = reader[columnName];
            return value == DBNull.Value ? defaultValue : value.ToString();
        }

        private bool Bool(IDataRecord r, string col) => r[col] != DBNull.Value && Convert.ToBoolean(r[col]);

        private MedicineItem FormatMedicine(IDataRecord reader)
        {
            bool mb = Bool(reader, "MorningBefore");
            bool ma = Bool(reader, "MorningAfter");
            bool ab = Bool(reader, "AfternoonBefore");
            bool aa = Bool(reader, "AfternoonAfter");
            bool nb = Bool(reader, "NightBefore");
            bool na = Bool(reader, "NightAfter");

            return new MedicineItem
            {
                DrugName = GetString(reader, "DrugName"),
                Timing = (ma || aa || na) ? "After Food" : "Before Food",
                Dosage = $"{(mb || ma ? "1" : "0")} - {(ab || aa ? "1" : "0")} - {(nb || na ? "1" : "0")}",
                PresetNote = GetString(reader, "Remarks")
            };
        }
        private void ShowError(string message)
        {
            pnlPatientDetails.Visible = false;
            pnlNotFound.Visible = true;
        }

        private string BuildConnectionString(string hospitalCode)
        {
            string safeCode = Regex.Replace(hospitalCode ?? "", @"[^A-Za-z0-9_\-]", "");
            string dbName = safeCode + "_Database";
            return $@"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog={dbName};Integrated Security = True;";
        }

        protected void PrintVisit_Click(object sender, CommandEventArgs e)
        {
            try
            {
                if (!int.TryParse(e.CommandArgument?.ToString(), out int prescriptionId))
                    throw new Exception("Invalid PrescriptionId.");

                // We’ll read HospitalCode inside the report page too (for connection string).
                Response.Redirect($"PriscriptionReport.aspx?PrescriptionId={prescriptionId}", endResponse: false);
            }
            catch (Exception ex)
            {
                ShowError("Error: " + ex.Message);
            }
        }

        protected void DeletePatient_Click(object sender, EventArgs e)
        {
            try
            {
                // patient id from query string (you’re already validating this)
                if (!int.TryParse(Request.QueryString["id"], out int patientId))
                    throw new Exception("Invalid PatientId.");

                string hospitalCode = "SHP001";
                if (string.IsNullOrWhiteSpace(hospitalCode))
                    throw new Exception("Session expired. Please log in again.");

                string cs = BuildConnectionString(hospitalCode);

                using (var con = new SqlConnection(cs))
                {
                    con.Open();
                    using (var tx = con.BeginTransaction())
                    {
                        // If you enabled ON DELETE CASCADE (Option A), this single command is enough:
                        // var sql = "DELETE FROM dbo.Patients WHERE PatientId = @pid";

                        // If you did NOT enable cascade, use Option B script:
                        var sql = @"
DELETE i
FROM dbo.PrescriptionItems i
JOIN dbo.Prescriptions p ON p.PrescriptionId = i.PrescriptionId
WHERE p.PatientId = @pid;

DELETE FROM dbo.Prescriptions WHERE PatientId = @pid;
DELETE FROM dbo.Patients      WHERE PatientId = @pid;";

                        using (var cmd = new SqlCommand(sql, con, tx))
                        {
                            cmd.Parameters.AddWithValue("@pid", patientId);
                            cmd.ExecuteNonQuery();
                        }

                        tx.Commit();
                    }
                }

                // Redirect back to list page after deletion
                Response.Redirect("PatientSearch.aspx", endResponse: false);
            }
            catch (Exception ex)
            {
                ShowError("Delete failed: " + ex.Message);
            }
        }



    }
}