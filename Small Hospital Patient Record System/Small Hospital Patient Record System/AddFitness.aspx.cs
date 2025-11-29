using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using Small_Hospital_Patient_Record_System.Data_Layer;
using Small_Hospital_Patient_Record_System.Business_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class AddFitness : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Optionally: pre-set today dates on first load if not using the JS default
                // txtExamDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
                // txtResumeFrom.Text = DateTime.Today.ToString("yyyy-MM-dd");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Get the current hospital code
                var hospitalCode = new DatabaseDB().GetCurrentHospitalCode();

                // Ensure the target DB exists and objects are ready
                new DatabaseDB().CreateDatabase(hospitalCode);

                // Map data to DTO
                int? age = string.IsNullOrWhiteSpace(txtAge.Text) ? (int?)null : int.Parse(txtAge.Text);
                var dto = new FitnessCertificateDto
                {
                    PatientName = txtPatientName.Text.Trim(),
                    Age = age,
                    Gender = ddlGender.SelectedValue,
                    ExaminationDate = DateTime.Parse(txtExamDate.Text),
                    FitnessType = ddlFitnessType.SelectedValue
                    //ResumeFromDate = DateTime.Parse(txtResumeFrom.Text)
                };

                // Save fitness certificate using the repository
                var repo = new FitnessRepository(DatabaseDB.BuildConnToDb, DatabaseDB.GetSafeDbName);
                int certId = repo.Save(hospitalCode, dto);

                // Show the certificate ID or redirect to a report
                pnlCertId.Visible = true;
                txtCertificateId.Text = certId.ToString();

                // Redirect to the RDLC viewer
                Response.Redirect($"~/FitnessReport.aspx?id={certId}", false);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Save failed: " + Server.HtmlEncode(ex.Message);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}