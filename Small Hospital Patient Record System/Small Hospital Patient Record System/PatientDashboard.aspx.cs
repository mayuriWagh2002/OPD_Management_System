using System;
using System.Data.SqlClient;
using System.Text.RegularExpressions;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PatientDashboard : System.Web.UI.Page
    {
        // Adjust if your plan/limit differs
        private const int ImageStorageLimit = 100;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            // Get hospital code from session to connect to the right database
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode))
            {
                // Redirect to login or show an error if the hospital code is not found
                // For now, we'll just show default values.
                ShowDefaultValues();
                return;
            }

            string connectionString = BuildConnectionString(hospitalCode);

            try
            {
                // Fill the 2 cards on first load
                litTotalPatients.Text = GetTotalPatientCount(connectionString).ToString();
                litTotalCashRecipt.Text = GetTotalCashReceiptCount(connectionString).ToString();
                litTotalFitnessCertificate.Text = GetTotalFitnessCertificateCount(connectionString).ToString();
                litTotalIllnessCertificate.Text = GetTotalIllnessCertificateCount(connectionString).ToString();

                //int imagesCount = GetTotalImagesCount(connectionString);
                //litImagesStored.Text = $"{imagesCount}/{ImageStorageLimit}";
            }
            catch (Exception ex) // Handle potential connection errors
            {
                // Optional: Log the exception ex.ToString()
                ShowDefaultValues();
            }
        }

        private void ShowDefaultValues()
        {
            litTotalPatients.Text = "0";
            //litImagesStored.Text = $"0/{ImageStorageLimit}";
            litTotalCashRecipt.Text = "0";
            litTotalFitnessCertificate.Text = "0";
            litTotalIllnessCertificate.Text = "0";
        }

        // NEW: Fetches the total number of all patients
        private int GetTotalPatientCount(string connectionString)
        {
            const string sql = "SELECT COUNT(*) FROM dbo.Patients;";
            return ExecuteScalar(sql, connectionString);
        }
        private int GetTotalCashReceiptCount(string connectionString)
        {
            const string sql = "SELECT COUNT(*) FROM dbo.PaymentReceipt;";
            return ExecuteScalar(sql, connectionString);
        }
        private int GetTotalFitnessCertificateCount(string connectionString)
        {
            const string sql = "SELECT COUNT(*) FROM dbo.MedicalFitnessCertificate;";
            return ExecuteScalar(sql, connectionString);
        }
        private int GetTotalIllnessCertificateCount(string connectionString)
        {
            const string sql = "SELECT COUNT(*) FROM dbo.MedicalIllnessCertificate;";
            return ExecuteScalar(sql, connectionString);
        }

        // NEW: Fetches the total number of all images
        //private int GetTotalImagesCount(string connectionString)
        //{
        //    const string sql = "SELECT COUNT(*) FROM dbo.Images;";
        //    return ExecuteScalar(sql, connectionString);
        //}

        // Helper method to run COUNT(*) queries safely
        private int ExecuteScalar(string sql, string connectionString)
        {
            if (string.IsNullOrWhiteSpace(connectionString)) return 0;

            using (var con = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                object val = cmd.ExecuteScalar();
                return (val == DBNull.Value) ? 0 : Convert.ToInt32(val);
            }
        }

        // Helper method to build the connection string dynamically, based on your DatabaseDB.cs logic
        private string BuildConnectionString(string hospitalCode)
        {
            // Sanitize hospital code to create a safe database name
            string safeCode = Regex.Replace(hospitalCode, @"[^A-Za-z0-9_\-]", "");
            string dbName = safeCode + "_Database";

            // Build the connection string
            var builder = new SqlConnectionStringBuilder
            {
                DataSource = @"MAYURI_WAGH\SQLEXPRESS", // Your SQL Server instance name
                InitialCatalog = dbName,
                //UserID = "sa",               // SQL Authentication
                //Password = "admin@123",      // SQL Authentication
                IntegratedSecurity = true   // must be false when using UserID/Password
            };
            return builder.ConnectionString;
        }
    }
}