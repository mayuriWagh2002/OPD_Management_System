using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Small_Hospital_Patient_Record_System.Data_Layer;
using Small_Hospital_Patient_Record_System.Business_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class AddIllness : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnSaveIllness_Click(object sender, EventArgs e)
        {
            try
            {
                var hospitalCode = new DatabaseDB().GetCurrentHospitalCode();

                // Ensure the dynamic DB exists
                new DatabaseDB().CreateDatabase(hospitalCode);
                new DatabaseDB().EnsureIllnessCertificateTable(DatabaseDB.GetSafeDbName(hospitalCode));

                int? age = string.IsNullOrWhiteSpace(txtAge.Text) ? (int?)null : int.Parse(txtAge.Text);

                var dto = new IllnessCertificateDto
                {
                    PatientName = txtPatientName.Text.Trim(),
                    Age = age,
                    Gender = ddlGender.SelectedValue,
                    ExaminationDate = DateTime.Parse(txtExaminationDate.Text).Date,
                    Illness = txtIllness.Text.Trim(),
                    UnfitFrom = DateTime.Parse(txtStartDate.Text).Date,
                    UnfitTo = DateTime.Parse(txtEndDate.Text).Date,
                    ResumeDate = string.IsNullOrWhiteSpace(txtResumeDate.Text) ? (DateTime?)null : DateTime.Parse(txtResumeDate.Text).Date
                };

                var repo = new IllnessRepository(DatabaseDB.BuildConnToDb(DatabaseDB.GetSafeDbName(hospitalCode)));
                int certId = repo.Save(dto);

                pnlCertId.Visible = true;
                txtCertificateId.Text = certId.ToString();

                // Redirect to RDLC report page
                Response.Redirect($"~/illnessReport.aspx?id={certId}", false);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Save failed: " + Server.HtmlEncode(ex.Message);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

    }
}