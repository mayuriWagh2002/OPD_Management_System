using System;
using Small_Hospital_Patient_Record_System.Business_Layer;
using Small_Hospital_Patient_Record_System.Data_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class AddReference : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmitReference_Click(object sender, EventArgs e)
        {
            try
            {
                var db = new DatabaseDB();
                var hospitalCode = db.GetCurrentHospitalCode();

                if (string.IsNullOrWhiteSpace(hospitalCode))
                {
                    lblMsg.Text = "Hospital code not found. Please log in again.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                db.CreateDatabase(hospitalCode);

                string dbName = DatabaseDB.GetSafeDbName(hospitalCode);
                db.EnsureReferenceTextTable(dbName);

                string text = txtReferenceText.Text?.Trim();
                if (string.IsNullOrWhiteSpace(text))
                {
                    lblMsg.Text = "Please enter some text.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                // Save the reference text to DB
                var repo = new ReferenceTextRepository(DatabaseDB.BuildConnToDb(dbName));
                var dto = new ReferenceTextDto { ReferenceText = text };
                int newId = repo.Save(dto);

                if (newId > 0)
                {
                    lblMsg.Text = "Saved successfully.";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    txtReferenceText.Text = string.Empty;

                    // Redirect to RDLC page with ID
                    Response.Redirect($"~/ReferenceLetter.aspx?id={newId}", false);
                }
                else
                {
                    lblMsg.Text = "Nothing was saved.";
                    lblMsg.ForeColor = System.Drawing.Color.OrangeRed;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Save failed: " + Server.HtmlEncode(ex.Message);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}