using Microsoft.Reporting.WebForms;
using Small_Hospital_Patient_Record_System.Business_Layer;
using Small_Hospital_Patient_Record_System.Data_Layer;
using System;
using System.Linq;

namespace Small_Hospital_Patient_Record_System
{
    public partial class ReferenceLetter : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            // 1) Get id safely
            if (!int.TryParse(Request.QueryString["id"], out var id)) return;

            // 2) Resolve DB & fetch text
            var db = new DatabaseDB();
            var hospitalCode = db.GetCurrentHospitalCode();
            var dbName = DatabaseDB.GetSafeDbName(hospitalCode);

            var repo = new ReferenceTextRepository(DatabaseDB.BuildConnToDb(dbName));
            string referenceText = repo.GetById(id) ?? string.Empty;

            // 3) Load RDLC
            ReportViewer1.Reset();
            ReportViewer1.ProcessingMode = ProcessingMode.Local;
            ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/BlankForm.rdlc");
            ReportViewer1.LocalReport.DataSources.Clear();

            // 4) (Optional) sanity check which RDLC got loaded and which params it expects
            //    If this throws, you know ReportPath is wrong or the RDLC is invalid.
            var definedParams = ReportViewer1.LocalReport.GetParameters().Select(p => p.Name).ToList();

            // 5) Ensure the parameter exists
            if (!definedParams.Contains("ReferenceText"))
            {
                // Surface a clear message for quick diagnosis
                throw new InvalidOperationException(
                    "The RDLC loaded at ~/BlankForm.rdlc does not define a report parameter named 'ReferenceText'. " +
                    "Open the RDLC and add a Text parameter called 'ReferenceText', or check the ReportPath.");
            }

            // 6) Set parameter and refresh
            ReportViewer1.LocalReport.SetParameters(new[]
            {
                new ReportParameter("ReferenceText", referenceText)
            });

            ReportViewer1.LocalReport.Refresh();
        }
    }
}