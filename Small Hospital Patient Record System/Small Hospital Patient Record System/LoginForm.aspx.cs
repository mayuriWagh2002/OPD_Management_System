using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Small_Hospital_Patient_Record_System.Business_Layer;
using Small_Hospital_Patient_Record_System.Data_Layer;


namespace Small_Hospital_Patient_Record_System
{
    public partial class LoginForm : System.Web.UI.Page
    {
        DatabaseDB dal = new DatabaseDB();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string hospitalCode = txtHospitalCode.Text.Trim();
                string userCode = txtUserCode.Text.Trim();
                string pin = txtPin.Text.Trim();

                if (string.IsNullOrEmpty(hospitalCode) || string.IsNullOrEmpty(userCode) || string.IsNullOrEmpty(pin))
                {
                    lblMessage.Text = "Please enter all fields!";
                    return;
                }

                // First time: Create DB + Tables if not exists
                dal.CreateDatabase(hospitalCode); // This will create the database

                //Session["HospitalCode"] = hospitalCode;

                // Create a user object with the entered credentials
                Database user = new Database
                {
                    Code = userCode,
                    Pin = pin
                };

                // Now validate login after database creation
                bool isValid = dal.ValidateLogin(user, hospitalCode);

                if (isValid)
                {
                    //    Session.Timeout = 270; // 4h 30m
                    //    Session["UserCode"] = user.Code;
                    Response.Redirect("PatientDashboard.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid User Code or PIN!";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

    }
}