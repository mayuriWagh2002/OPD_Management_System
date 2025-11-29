using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PaymentReceiptReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Get ReceiptId from query string
                string receiptIdStr = Request.QueryString["id"];
                if (int.TryParse(receiptIdStr, out int receiptId))
                {
                    try
                    {
                        // Fetch data for the receipt
                        DataSet ds = GetPaymentReceiptData(receiptId);

                        if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                        {
                            // Set RDLC path
                            ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/PaymentReceiptWizard.rdlc");

                            // Bind the dataset
                            ReportDataSource rds = new ReportDataSource("DataSet1", ds.Tables[0]);
                            ReportViewer1.LocalReport.DataSources.Clear();
                            ReportViewer1.LocalReport.DataSources.Add(rds);

                            // Refresh the report
                            ReportViewer1.LocalReport.Refresh();
                        }
                        else
                        {
                            lblMsg.Text = "No data found for the specified receipt.";
                            lblMsg.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMsg.Text = "Error fetching data: " + ex.Message;
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                    }
                }
                else
                {
                    lblMsg.Text = "Invalid receipt ID.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        // Method to fetch receipt data from database
        private DataSet GetPaymentReceiptData(int receiptId)
        {
            string connectionString = @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security = True;";

            using (var con = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(@"
        SELECT *
        FROM dbo.PaymentReceipt
        WHERE ReceiptId = @ReceiptId;", con))
            {
                cmd.Parameters.Add("@ReceiptId", SqlDbType.Int).Value = receiptId;

                var da = new SqlDataAdapter(cmd);
                var ds = new DataSet("DataSet1");
                da.Fill(ds);
                return ds;
            }
        }

    }
}
