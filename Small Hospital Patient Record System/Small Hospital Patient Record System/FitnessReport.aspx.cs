using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace Small_Hospital_Patient_Record_System
{
    public partial class FitnessReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve the certificate ID from the query string
                string certId = Request.QueryString["id"];
                Console.WriteLine("Certificate ID from URL: " + certId);

                if (!string.IsNullOrEmpty(certId))
                {
                    try
                    {
                        // Fetch data based on the CertificateId
                        DataSet ds1 = GetFitnessData(certId);  // Fitness Data


                        if (ds1 != null && ds1.Tables.Count > 0 && ds1.Tables[0].Rows.Count > 0)
                        {
                            // Bind the fetched data to the report
                            ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/FitnessReportWizard.rdlc");

                            // Create ReportDataSource to bind the data
                            ReportDataSource rds1 = new ReportDataSource("DataSet1", ds1.Tables[0]);

                            ReportViewer1.LocalReport.DataSources.Clear();
                            ReportViewer1.LocalReport.DataSources.Add(rds1);

                            // Refresh the report viewer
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

        // Method to fetch fitness data based on CertificateId
        private DataSet GetFitnessData(string certId)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security = True;"))
            {
                SqlCommand cmd = new SqlCommand(@"
                    SELECT PatientName, Age, Gender, ExaminationDate, FitnessType
                    FROM MedicalFitnessCertificate
                    WHERE CertificateId = @CertificateId", con);

                cmd.Parameters.AddWithValue("@CertificateId", Convert.ToInt32(certId));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet("DataSet1");
                da.Fill(ds);

                return ds;
            }
        }
    }
}