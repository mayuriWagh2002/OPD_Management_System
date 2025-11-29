using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace Small_Hospital_Patient_Record_System
{
    public partial class illnessReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 1️⃣ Get CertificateId from query string
                string certId = Request.QueryString["id"];

                if (!string.IsNullOrEmpty(certId))
                {
                    try
                    {
                        // 2️⃣ Fetch illness certificate data
                        DataSet ds = GetIllnessCertificateData(certId);

                        if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                        {
                            // 3️⃣ Bind data to RDLC
                            ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/IllnessReportWizard.rdlc");

                            ReportDataSource rds = new ReportDataSource("DataSet1", ds.Tables[0]);

                            ReportViewer1.LocalReport.DataSources.Clear();
                            ReportViewer1.LocalReport.DataSources.Add(rds);

                            ReportViewer1.LocalReport.Refresh();
                        }
                        else
                        {
                            lblMsg.Text = "No data found for the specified Certificate ID.";
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMsg.Text = "Error fetching data: " + ex.Message;
                    }
                }
                else
                {
                    lblMsg.Text = "Invalid Certificate ID.";
                }
            }
        }

        /// <summary>
        /// Fetches the illness certificate data from the database for the given CertificateId
        /// </summary>
        /// <param name="certId">Certificate ID from query string</param>
        /// <returns>DataSet containing illness certificate data</returns>
        private DataSet GetIllnessCertificateData(string certId)
        {
            string connectionString = @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security = True;";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string sql = @"
                    SELECT 
                        PatientName,
                        Age,
                        Gender,
                        ExaminationDate,
                        Illness,
                        UnfitFrom,
                        UnfitTo,
                        ResumeDate
                    FROM MedicalIllnessCertificate
                    WHERE CertificateId = @CertificateId";

                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@CertificateId", Convert.ToInt32(certId));

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataSet ds = new DataSet("DataSet1");
                    da.Fill(ds);

                    return ds;
                }
            }
        }
    }
}