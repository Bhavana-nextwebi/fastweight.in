using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            FillCapctha();
        }
        submit.Attributes.Add("onclick", " this.disabled = 'true';this.value='Please Wait...'; " + ClientScript.GetPostBackEventReference(submit, null) + ";");
    }
    protected void btn_contact_Click(object sender, EventArgs e)
    {
        lblStatus.Visible = true;
        try
        {
            if (Page.IsValid)
            {
                if (Convert.ToString(Session["captcha"]) != txtCaptcha.Text.Trim())
                {
                    txtBoxFName.Focus();
                    lblStatus.Text = "Invalid captcha!";
                    lblStatus.Attributes.Add("class", "alert alert-danger");
                    return;
                }
                else
                {
                    string Body = "Dear Sir/Madam," + "<br/>" + "<br/>" + txtBoxFName.Text + " successfully registered his/her Query " + "<br/>" + "<br/>" + "<b>Customer Details </b>:" + "<br/>" + "Full Name:" + txtBoxFName.Text + "<br/>" + "Contact No. : <a href='tel:+91" + txtBoxMobileNo.Text + "'>" + txtBoxMobileNo.Text + "</a><br/>" + "City :" + txtCity.Text + "<br/>" + "Message : " + txtMessage.Text + "<br/><br/>Regards,<br/>" + "Webmaster" + "<br/><br/>" + "Fast Weight Gain Capsules" + "<br/>" + "https://www.fastweightgaincapsules.com";
                    int exec = SendAwsMailEnqMainWebsite("Fast Weight Gain Capsules Contact", Body, " Fast Weight Gain Capsules Quick enquiry");
                    if (exec > 0)
                    {
                        txtBoxFName.Focus();
                        lblStatus.Text = "Your query has been posted successfully.. we will get back to you soon. Thank You!";
                        lblStatus.Attributes.Add("class", "alert alert-success");
                        txtBoxFName.Text = "";
                        txtCity.Text = "";
                        txtMessage.Text = "";
                        txtBoxMobileNo.Text = "";
                        txtCaptcha.Text = "";
                    }
                    else
                    {
                        txtBoxFName.Focus();
                        lblStatus.Text = "There is some problem please try after some time. Thank You!";
                        lblStatus.Attributes.Add("class", "alert alert-danger");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            txtBoxFName.Focus();
            lblStatus.Text = "There is some problem please try after some time. Thank You!";
            lblStatus.Attributes.Add("class", "alert alert-danger");
        }
    }
    protected void btnRefresh_Click(object sender, EventArgs e)
    {
        txtCaptcha.Text = "";
        FillCapctha();
    }
    void FillCapctha()
    {
        try
        {
            imgCaptcha.ImageUrl = "capcha.aspx?" + DateTime.Now.Ticks.ToString();
        }

        catch
        {
            throw;
        }
    }
    public static int SendAwsMailEnqMainWebsite(string sendername, string mailbody, string subject)
    {
        try
        {
            MailMessage mail = new MailMessage();
          mail.To.Add("Sales@tamazglobal.com");
            mail.From = new MailAddress("Sales@tamazglobal.com", sendername);
            mail.Subject = subject;
            mail.Body = mailbody;
            mail.IsBodyHtml = true;
            SmtpClient smtp = new SmtpClient();
            smtp.Host = ConfigurationManager.AppSettings["host"];
            smtp.Port = Convert.ToInt32(ConfigurationManager.AppSettings["port"]);
            smtp.Credentials = new System.Net.NetworkCredential
                           (ConfigurationManager.AppSettings["userName"], ConfigurationManager.AppSettings["password"]);
            smtp.EnableSsl = Convert.ToBoolean(ConfigurationManager.AppSettings["enableSsl"]);
            smtp.Send(mail);
            return 1;
        }
        catch (Exception ex)
        {
            return 0;
        }
    }
}