using System;
using System.Data;
using System.Data.SqlClient;
using Small_Hospital_Patient_Record_System.Data_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class FitnessHistory : System.Web.UI.Page
    {
        private readonly DatabaseDB dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindData();
            }
        }

        private void BindData(string searchQuery = "")
        {
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode))
            {
                lblMessage.Text = "Hospital session expired. Please log in again.";
                lblMessage.Visible = true;
                pnlEmpty.Visible = true;
                pnlTable.Visible = false;
                return;
            }

            string cs = dal.GetHospitalConnection(hospitalCode);

            using (SqlConnection con = new SqlConnection(cs))
            {
                try
                {
                    con.Open();

                    string sql = @"SELECT CertificateId, PatientName, Age, Gender, ExaminationDate, FitnessType, CreatedAt
                                   FROM dbo.MedicalFitnessCertificate
                                   WHERE 1=1";

                    if (!string.IsNullOrWhiteSpace(searchQuery))
                    {
                        sql += " AND (PatientName LIKE @Search OR FitnessType LIKE @Search)";
                    }

                    sql += " ORDER BY CreatedAt DESC";

                    SqlDataAdapter da = new SqlDataAdapter(sql, con);

                    if (!string.IsNullOrWhiteSpace(searchQuery))
                        da.SelectCommand.Parameters.AddWithValue("@Search", "%" + searchQuery + "%");

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        gvFitnessHistory.DataSource = dt;
                        gvFitnessHistory.DataBind();
                        pnlTable.Visible = true;
                        pnlEmpty.Visible = false;
                    }
                    else
                    {
                        pnlEmpty.Visible = true;
                        pnlTable.Visible = false;
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error loading data: " + ex.Message;
                    lblMessage.Visible = true;
                    pnlEmpty.Visible = true;
                    pnlTable.Visible = false;
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindData(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            BindData();
        }

        protected void gvFitnessHistory_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandArgument == null) return;

            int certId = Convert.ToInt32(e.CommandArgument);
            string hospitalCode = "SHP001";
            if (string.IsNullOrEmpty(hospitalCode)) return;

            if (e.CommandName == "PrintRow")
            {
                // Redirect to your fitness certificate RDLC page
                Response.Redirect($"~/FitnessReport.aspx?id={certId}", false);
            }
            else if (e.CommandName == "DeleteRow")
            {
                DeleteCertificate(hospitalCode, certId);
                BindData(txtSearch.Text.Trim());
            }
        }

        private void DeleteCertificate(string hospitalCode, int certId)
        {
            string cs = dal.GetHospitalConnection(hospitalCode);
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM dbo.MedicalFitnessCertificate WHERE CertificateId = @Id", con))
            {
                cmd.Parameters.AddWithValue("@Id", certId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
