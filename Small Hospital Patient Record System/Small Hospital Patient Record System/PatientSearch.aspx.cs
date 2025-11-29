using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PatientSearch : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindData();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindData();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtQuery.Text = string.Empty;
            txtFrom.Text = string.Empty;
            txtTo.Text = string.Empty;
            BindData();
        }

        private void BindData()
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode))
            {
                // Handle case where user is not logged in or session expired
                litCount.Text = "0";
                pnlEmpty.Visible = true;
                rptResults.DataSource = null;
                rptResults.DataBind();
                return;
            }

            string connectionString = BuildConnectionString(hospitalCode);
            var parameters = new List<SqlParameter>();

            // Base query to get all patients
            var queryBuilder = new StringBuilder(
     "SELECT PatientId, [Name], Phone, Age, Gender, VisitDate FROM dbo.Patients WHERE 1=1"
 );

            // Add text search filter (Name or Phone)
            if (!string.IsNullOrWhiteSpace(txtQuery.Text))
            {
                queryBuilder.Append(" AND ([Name] LIKE @Query OR Phone LIKE @Query)");
                parameters.Add(new SqlParameter("@Query", "%" + txtQuery.Text.Trim() + "%"));
            }

            // Add date range filters
            if (DateTime.TryParse(txtFrom.Text, out DateTime fromDate))
            {
                queryBuilder.Append(" AND VisitDate >= @FromDate");
                parameters.Add(new SqlParameter("@FromDate", fromDate));
            }

            if (DateTime.TryParse(txtTo.Text, out DateTime toDate))
            {
                queryBuilder.Append(" AND VisitDate <= @ToDate");
                parameters.Add(new SqlParameter("@ToDate", toDate));
            }

            queryBuilder.Append(" ORDER BY PatientId DESC");

            // Fetch data from the databases
            var dt = new DataTable();
            using (var con = new SqlConnection(connectionString))
            {
                using (var cmd = new SqlCommand(queryBuilder.ToString(), con))
                {
                    cmd.Parameters.AddRange(parameters.ToArray());
                    using (var sda = new SqlDataAdapter(cmd))
                    {
                        sda.Fill(dt);
                    }
                }
            }

            // Ensure that data is sorted properly by VisitDate DESC and Name ASC
            dt.DefaultView.Sort = "VisitDate DESC"; // Sorting the data explicitly in code
            rptResults.DataSource = dt.DefaultView; // Bind the sorted data to the repeater
            rptResults.DataBind();

            // Update count and visibility of the "empty" message
            litCount.Text = dt.Rows.Count.ToString();
            pnlEmpty.Visible = (dt.Rows.Count == 0);
        }

        protected void rptResults_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "open")
            {
                string patientId = e.CommandArgument.ToString();
                // Redirect to a patient details page (you'll need to create this page)
                Response.Redirect($"PatientDetails.aspx?id={patientId}");
            }
        }

        // Helper method to build the connection string dynamically
        private string BuildConnectionString(string hospitalCode)
        {
            string safeCode = Regex.Replace(hospitalCode, @"[^A-Za-z0-9_\-]", "");
            string dbName = safeCode + "_Database";

            return $@"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog={dbName};Integrated Security = True;";
        }
    }
}