using System;
using System.Data;
using System.Web.UI;
using Small_Hospital_Patient_Record_System.Data_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PrintPrescription : Page
    {
        private readonly DatabaseDB _dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            if ("SHP001" == null) { Response.Redirect("LoginForm.aspx"); return; }
            string hospital = Convert.ToString("SHP001");

            int id;
            if (!int.TryParse(Request.QueryString["id"], out id))
            {
                Response.Write("Invalid prescription id");
                Response.End();
                return;
            }

            DataSet ds = _dal.GetPrescriptionForPrint(hospital, id);
            if (ds.Tables.Count < 3 || ds.Tables[0].Rows.Count == 0)
            {
                Response.Write("Prescription not found.");
                Response.End();
                return;
            }

            // clinic
            var c = ds.Tables[2].Rows[0];
            litClinicName.Text = Convert.ToString(c["ClinicName"]);
            litAddress.Text = Convert.ToString(c["AddressLine"]);
            litPhone.Text = Convert.ToString(c["Phone"]);
            litDoctorName.Text = Convert.ToString(c["DoctorName"]);
            litDegree.Text = Convert.ToString(c["DegreeLine"]);
            litRegNo.Text = Convert.ToString(c["RegNo"]);
            litExtra.Text = Convert.ToString(c["ExtraLine"]);

            // header & vitals
            var h = ds.Tables[0].Rows[0];
            DateTime vd = Convert.ToDateTime(h["VisitDate"]);
            litDate.Text = vd.ToString("dd-MM-yyyy");
            string bp = "";
            if (h["BP_Sys"] != DBNull.Value && h["BP_Dia"] != DBNull.Value)
                bp = Convert.ToInt32(h["BP_Sys"]) + "/" + Convert.ToInt32(h["BP_Dia"]);
            litBP.Text = bp;
            litPulse.Text = h["Pulse"] == DBNull.Value ? "" : Convert.ToInt32(h["Pulse"]).ToString();
            litWeight.Text = h["Weight"] == DBNull.Value ? "" : Convert.ToDecimal(h["Weight"]).ToString("0.0");
            litNotes.Text = h["Notes"] == DBNull.Value ? "" : Convert.ToString(h["Notes"]);

            // items
            repItems.DataSource = ds.Tables[1];
            repItems.DataBind();
        }
    }
}
