//using System;
//using System.Data;
//using System.Data.SqlClient;
//using Microsoft.Reporting.WebForms;

//namespace Small_Hospital_Patient_Record_System
//{
//    public partial class PriscriptionReport : System.Web.UI.Page
//    {
//        protected void Page_Load(object sender, EventArgs e)
//        {
//            if (!IsPostBack)
//            {
//                // Retrieve the PrescriptionId from the query string
//                string prescriptionIdParam = Request.QueryString["PrescriptionId"];

//                // Default to 16 if no PrescriptionId provided
//                int prescriptionId = 16;
//                if (!string.IsNullOrEmpty(prescriptionIdParam))
//                {
//                    int.TryParse(prescriptionIdParam, out prescriptionId);
//                }

//                // Set the report path
//                ReportViewer1.LocalReport.ReportPath = Server.MapPath("PriscriptionReport.rdlc");

//                try
//                {
//                    // Fetch the data using the dynamic prescriptionId
//                    DataSet ds1 = Priscription(prescriptionId); // Prescription data
//                    DataSet ds2 = Clinic(1); // Clinic data (You can adjust the query accordingly)

//                    // Make sure the datasets have data before binding
//                    if (ds1.Tables[0].Rows.Count == 0)
//                    {
//                        throw new Exception("No prescription data found.");
//                    }
//                    if (ds2.Tables[0].Rows.Count == 0)
//                    {
//                        throw new Exception("No clinic data found.");
//                    }

//                    // Set up the report data sources
//                    ReportViewer1.LocalReport.DataSources.Clear();

//                    // Create the data sources for the report
//                    ReportDataSource rds1 = new ReportDataSource("DataSet1", ds1.Tables[0]);
//                    ReportDataSource rds2 = new ReportDataSource("DataSet2", ds2.Tables[0]);

//                    // Add the data sources to the report
//                    ReportViewer1.LocalReport.DataSources.Add(rds1);
//                    ReportViewer1.LocalReport.DataSources.Add(rds2);

//                    // Refresh the report to load the data
//                    ReportViewer1.LocalReport.Refresh();
//                }
//                catch (Exception ex)
//                {
//                    // Handle any errors
//                    Console.WriteLine("Error loading report: " + ex.Message);
//                    // You can display the error message to the user or log it
//                    ClientScript.RegisterStartupScript(GetType(), "alert", "alert('Error: " + ex.Message + "');", true);
//                }
//            }
//        }

//        // This function gets the first dataset (PrescriptionItems)
//        public DataSet Priscription(int id)
//        {
//            string connectionString = @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security=True";
//            string query = "select * from Priscription ('" + id + "')"; // Use parameterized query

//            using (SqlConnection con = new SqlConnection(connectionString))
//            using (SqlCommand cmd = new SqlCommand(query, con))
//            {


//                SqlDataAdapter da = new SqlDataAdapter(cmd);
//                DataSet ds = new DataSet("DataSet1");
//                da.Fill(ds);
//                return ds;
//            }
//        }

//        // This function gets the second dataset (Clinic)
//        public DataSet Clinic(int idd)
//        {
//            string connectionString = @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security=True";
//            string query = "select * from Clinic ('" + idd + "')"; // Use parameterized query

//            using (SqlConnection con = new SqlConnection(connectionString))
//            using (SqlCommand cmd = new SqlCommand(query, con))
//            {


//                SqlDataAdapter da = new SqlDataAdapter(cmd);
//                DataSet ds = new DataSet("DataSet2");
//                da.Fill(ds);
//                return ds;
//            }
//        }
//    }
//}
using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.Reporting.WebForms;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PriscriptionReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ReportViewer1.LocalReport.ReportPath = Server.MapPath("PriscriptionReport.rdlc");
                int id =  Convert.ToInt32(Request.QueryString["PrescriptionId"]);
                int idd = 1;
                //int idd = Convert.ToInt32(Request.QueryString["id"]);
                try
                {
                    DataSet ds1 = Priscription(id);
                    DataSet ds2 = Clinic(idd);

                    ReportViewer1.LocalReport.DataSources.Clear();

                    ReportDataSource rds = new ReportDataSource("DataSet2", ds1.Tables[0]);
                    ReportDataSource rds1 = new ReportDataSource("DataSet1", ds2.Tables[0]);

                    ReportViewer1.LocalReport.DataSources.Add(rds);
                    ReportViewer1.LocalReport.DataSources.Add(rds1);

                    ReportViewer1.LocalReport.Refresh();
                }
                catch (Exception)
                {

                }
            }
        }

        // This function gets the first dataset (PrescriptionItems)
        //public DataSet Priscription(int id)
        //{
        //    SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security=True;");
        //    con.Open();

        //    SqlCommand cmd = new SqlCommand("select * from Priscription ('" + id + "')", con);
        //    SqlDataAdapter da = new SqlDataAdapter(cmd);

        //    DataSet ds = new DataSet("DataSet2");
        //    da.Fill(ds);

        //    con.Close();
        //    return ds;
        //}
        public DataSet Priscription(int id)
        {
            using (SqlConnection con = new SqlConnection(
                @"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security = True;"))
            {
                SqlCommand cmd = new SqlCommand(@"
            SELECT a.Name, a.Phone, a.Age, a.Gender,
                   a.VisitDate as PaitientVisitDate, a.Diagnosis, a.Prescription, a.PastHistory, a.FollowUpDays, 
                   b.VisitDate as PriscriptionVisitDate, b.BP_Sys, b.BP_Dia, b.Pulse, b.Weight, b.Notes,
                   b.Diagnosis as priscriptionDgnosis, 
                   c.DrugName, c.MorningBefore, c.MorningAfter, c.AfternoonBefore, c.AfternoonAfter,
                   c.NightBefore, c.NightAfter, c.Days, c.Remarks
            FROM Patients AS a
            JOIN Prescriptions AS b ON a.PatientId = b.PatientId
            LEFT JOIN PrescriptionItems AS c ON c.PrescriptionId = b.PrescriptionId
            WHERE b.PrescriptionId = @id", con);

                cmd.Parameters.AddWithValue("@id", id);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet("DataSet2");
                da.Fill(ds);

                return ds;
            }
        }


        // This function gets the second dataset (You can modify the query to suit your requirements)
        public DataSet Clinic(int idd)
        {
            SqlConnection con = new SqlConnection(@"Data Source=MAYURI_WAGH\SQLEXPRESS;Initial Catalog=SHP001_Database;Integrated Security = True;");
            con.Open();

            SqlCommand cmd = new SqlCommand("select * from Clinic ('" + idd + "')", con);  // Change the table/query as needed
            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataSet ds = new DataSet("DataSet1");
            da.Fill(ds);

            con.Close();    
            return ds;
        }
    }
}