using System;
using System.Web.UI;
using Small_Hospital_Patient_Record_System.Business_Layer;
using Small_Hospital_Patient_Record_System.Data_Layer;

namespace Small_Hospital_Patient_Record_System
{
    public partial class PaymentReceipt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSaveReceipt_Click(object sender, EventArgs e)
        {
            try
            {
                var hospitalCode = new DatabaseDB().GetCurrentHospitalCode();

                // Ensure dynamic database and table exist
                new DatabaseDB().CreateDatabase(hospitalCode);
                new DatabaseDB().EnsurePaymentReceiptTable(DatabaseDB.GetSafeDbName(hospitalCode));

                // 1) Parse amount safely
                decimal amount = 0;
                if (!decimal.TryParse(txtAmount.Text.Trim(), out amount))
                {
                    lblMsg.Text = "Amount is not valid.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                // 2) Parse consultation date (required)
                DateTime consultDate;
                if (!DateTime.TryParse(txtConsultDate.Text, out consultDate))
                {
                    lblMsg.Text = "Consultation Date is not valid.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                // 3) Parse customised date (optional)
                DateTime? customDate = null;
                if (!string.IsNullOrWhiteSpace(txtCustomDate.Text))
                {
                    DateTime tmp;
                    if (DateTime.TryParse(txtCustomDate.Text, out tmp))
                    {
                        customDate = tmp;
                    }
                    else
                    {
                        // if you want to block save on bad custom date, uncomment:
                        // lblMsg.Text = "Customised Date is not valid.";
                        // lblMsg.ForeColor = System.Drawing.Color.Red;
                        // return;
                    }
                }

                // 4) Build DTO
                var dto = new PaymentReceiptDto
                {
                    PatientName = txtPatientName.Text.Trim(),
                    AgeSex = txtAge.Text.Trim(),
                    Amount = amount,
                    AmountWords = txtAmountWords.Text.Trim(),
                    ConsultationDate = consultDate,

                    // NEW:
                    CustomisedDate = customDate  // <-- add this property in DTO
                };

                // 5) Save
                var repo = new PaymentReceiptRepository(
                    DatabaseDB.BuildConnToDb(DatabaseDB.GetSafeDbName(hospitalCode))
                );
                int receiptId = repo.Save(dto);

                // 6) Show generated ID
                pnlReceiptId.Visible = true;
                txtReceiptId.Text = receiptId.ToString();

                // 7) Go to RDLC
                Response.Redirect($"~/PaymentReceiptReport.aspx?id={receiptId}", false);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Save failed: " + Server.HtmlEncode(ex.Message);
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
