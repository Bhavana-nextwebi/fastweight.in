using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Web;

public partial class payment_status : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Read Razorpay POST values
        string razorPaymentId = Request.Form["razorpay_payment_id"] ?? "";

        // Pull Session data
        string name = Session["CheckoutName"] as string ?? "";
        string email = Session["CheckoutEmail"] as string ?? "";
        string mobile = Session["CheckoutMobile"] as string ?? "";
        string city = Session["CheckoutCity"] as string ?? "";
        string address = Session["CheckoutAddress"] as string ?? "";
        string product = Session["CheckoutProduct"] as string ?? "";
        string price = Session["CheckoutPrice"] as string ?? "";

        bool success = !string.IsNullOrEmpty(razorPaymentId);

        if (success)
        {
            pnlSuccess.Visible = true;
            litName.Text = HttpUtility.HtmlEncode(name);
            litProduct.Text = HttpUtility.HtmlEncode(product);
            litAmount.Text = HttpUtility.HtmlEncode(price);
            litPaymentId.Text = HttpUtility.HtmlEncode(razorPaymentId);
            litCity.Text = HttpUtility.HtmlEncode(city);

            // Send both mails — silently catch errors so page never crashes
            try { SendAdminMail(name, email, mobile, city, address, product, price, razorPaymentId); } catch { }
            try { SendBuyerMail(name, email, mobile, city, product, price, razorPaymentId); } catch { }

            // Clear Session
            Session.Remove("CheckoutName"); Session.Remove("CheckoutEmail");
            Session.Remove("CheckoutMobile"); Session.Remove("CheckoutCity");
            Session.Remove("CheckoutAddress"); Session.Remove("CheckoutProduct");
            Session.Remove("CheckoutPrice"); Session.Remove("CheckoutAmount");
        }
        else
        {
            pnlFail.Visible = true;
        }
    }

    // ═══════════════════════════════════════════
    // ADMIN MAIL
    // ═══════════════════════════════════════════
    private void SendAdminMail(string name, string email, string mobile,
                               string city, string address,
                               string product, string price, string paymentId)
    {
        string toAdmin = ConfigurationManager.AppSettings["ToMail"];
        string subject = "New Order Received - " + product;

        string body = @"
<table width='100%' cellpadding='0' cellspacing='0' style='background:#f4f7f1;font-family:Arial,sans-serif;'>
<tr><td align='center' style='padding:30px 15px;'>
<table width='560' cellpadding='0' cellspacing='0' style='background:#fff;border-radius:12px;border:1px solid #d6e9bf;overflow:hidden;'>

  <!-- HEADER -->
  <tr>
    <td style='background:#334f24;padding:28px 32px;text-align:center;'>
      <p style='margin:0 0 4px;font-size:11px;letter-spacing:1.4px;text-transform:uppercase;color:#b8d49a;'>Admin Notification</p>
      <h1 style='margin:0;font-size:22px;color:#ffffff;font-weight:700;'>New Order Received</h1>
      <p style='margin:6px 0 0;font-size:13px;color:#b8d49a;'>Fast Weight Gain Capsules</p>
    </td>
  </tr>

  <!-- ALERT -->
  <tr>
    <td style='padding:20px 32px 0;'>
      <div style='background:#e6f5e6;border-left:4px solid #2d7a2d;border-radius:8px;padding:12px 16px;font-size:13px;color:#2d7a2d;font-weight:600;'>
        ✅ Payment confirmed — please process and dispatch this order.
      </div>
    </td>
  </tr>

  <!-- PRODUCT -->
  <tr>
    <td style='padding:22px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Product Ordered</p>
      <table width='100%' cellpadding='0' cellspacing='0' style='background:#f0f7e8;border:1px solid #c4dba8;border-radius:9px;'>
        <tr>
          <td style='padding:14px 18px;font-size:30px;width:50px;'>💊</td>
          <td style='padding:14px 0;'>
            <strong style='font-size:15px;color:#1e3a0f;display:block;'>" + HtmlEnc(product) + @"</strong>
            <span style='font-size:12px;color:#6b8a56;'>Fast Weight Gain Capsules Advanced Formula</span>
          </td>
          <td style='padding:14px 18px;font-size:22px;font-weight:700;color:#334f24;white-space:nowrap;text-align:right;'>" + HtmlEnc(price) + @"</td>
        </tr>
      </table>
    </td>
  </tr>

  <!-- PAYMENT ID -->
  <tr>
    <td style='padding:18px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Payment Details</p>
      <div style='background:#fff9e6;border:1px solid #f0d080;border-radius:8px;padding:12px 16px;font-size:13px;color:#7a5c00;word-break:break-all;'>
        Razorpay Payment ID: <strong>" + HtmlEnc(paymentId) + @"</strong>
      </div>
    </td>
  </tr>

  <!-- CUSTOMER INFO -->
  <tr>
    <td style='padding:18px 32px 24px;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Customer Details</p>
      <table width='100%' cellpadding='0' cellspacing='0'>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;width:38%;'>Full Name</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(name) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;'>Mobile</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(mobile) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;'>Email</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(email) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;'>City</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(city) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;'>Delivery Address</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;'>" + HtmlEnc(address) + @"</td></tr>
      </table>
    </td>
  </tr>

  <!-- FOOTER -->
  <tr>
    <td style='background:#f4f7f1;padding:16px 32px;text-align:center;border-top:1px solid #ecf4e3;font-size:11px;color:#6b8a56;'>
      This is an automated notification from Fast Weight Gain Capsules.
    </td>
  </tr>

</table>
</td></tr>
</table>";

        SendMail(toAdmin, subject, body);
    }

    // ═══════════════════════════════════════════
    // BUYER MAIL
    // ═══════════════════════════════════════════
    private void SendBuyerMail(string name, string email, string mobile,
                               string city, string product, string price, string paymentId)
    {
        string firstName = name.Contains(" ") ? name.Split(' ')[0] : name;
        string subject = "Order Confirmed - " + product + " | Fast Weight Gain Capsules";

        string body = @"
<table width='100%' cellpadding='0' cellspacing='0' style='background:#f4f7f1;font-family:Arial,sans-serif;'>
<tr><td align='center' style='padding:30px 15px;'>
<table width='560' cellpadding='0' cellspacing='0' style='background:#fff;border-radius:12px;border:1px solid #d6e9bf;overflow:hidden;'>

  <!-- HEADER -->
  <tr>
    <td style='background:#334f24;padding:32px 32px 26px;text-align:center;'>
      <p style='margin:0 0 10px;font-size:11px;letter-spacing:1.4px;text-transform:uppercase;color:#b8d49a;background:rgba(255,255,255,0.1);display:inline-block;padding:3px 14px;border-radius:20px;'>Order Confirmed</p>
      <h1 style='margin:0;font-size:24px;color:#ffffff;font-weight:700;'>Thank You, " + HtmlEnc(firstName) + @"! 🎉</h1>
      <p style='margin:8px 0 0;font-size:13px;color:#b8d49a;'>Your payment has been received &amp; order is confirmed.</p>
    </td>
  </tr>

  <!-- HERO MSG -->
  <tr>
    <td style='background:#f0f7e8;padding:18px 32px;text-align:center;border-bottom:1px solid #d6e9bf;'>
      <p style='margin:0 0 4px;font-size:16px;font-weight:700;color:#1e3a0f;'>We're preparing your package 📦</p>
      <p style='margin:0;font-size:13px;color:#6b8a56;'>Expected delivery: <strong>4–7 business days</strong> across India</p>
    </td>
  </tr>

  <!-- ORDER -->
  <tr>
    <td style='padding:22px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Your Order</p>
      <table width='100%' cellpadding='0' cellspacing='0' style='background:#f0f7e8;border:1px solid #c4dba8;border-radius:9px;'>
        <tr>
          <td style='padding:14px 18px;font-size:30px;width:50px;'>💊</td>
          <td style='padding:14px 0;'>
            <strong style='font-size:15px;color:#1e3a0f;display:block;'>" + HtmlEnc(product) + @"</strong>
            <span style='font-size:12px;color:#6b8a56;'>Fast Weight Gain Capsules Advanced Formula</span>
          </td>
          <td style='padding:14px 18px;font-size:22px;font-weight:700;color:#334f24;white-space:nowrap;text-align:right;'>" + HtmlEnc(price) + @"</td>
        </tr>
      </table>
      <!-- breakdown -->
      <table width='100%' cellpadding='0' cellspacing='0' style='margin-top:10px;'>
        <tr>
          <td style='font-size:13px;color:#527a38;padding:7px 0;border-bottom:1px solid #f0f5eb;'>Subtotal</td>
          <td style='font-size:13px;color:#527a38;padding:7px 0;border-bottom:1px solid #f0f5eb;text-align:right;'>" + HtmlEnc(price) + @"</td>
        </tr>
        <tr>
          <td style='font-size:13px;color:#527a38;padding:7px 0;border-bottom:1px solid #f0f5eb;'>Shipping</td>
          <td style='font-size:11px;font-weight:700;color:#2d7a2d;background:#e6f5e6;padding:2px 9px;border-radius:20px;text-align:right;'>FREE</td>
        </tr>
        <tr>
          <td style='font-size:13px;color:#527a38;padding:7px 0;border-bottom:1px solid #f0f5eb;'>GST / Taxes</td>
          <td style='font-size:13px;color:#527a38;padding:7px 0;border-bottom:1px solid #f0f5eb;text-align:right;'>Included</td>
        </tr>
        <tr>
          <td style='font-size:15px;font-weight:700;color:#1e3a0f;padding:10px 0;border-top:2px solid #334f24;'>Total Paid</td>
          <td style='font-size:15px;font-weight:700;color:#1e3a0f;padding:10px 0;border-top:2px solid #334f24;text-align:right;'>" + HtmlEnc(price) + @"</td>
        </tr>
      </table>
    </td>
  </tr>

  <!-- PAYMENT ID -->
  <tr>
    <td style='padding:18px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Payment Confirmation</p>
      <div style='background:#fff9e6;border:1px solid #f0d080;border-radius:8px;padding:12px 16px;font-size:12px;color:#7a5c00;word-break:break-all;'>
        Payment ID: <strong>" + HtmlEnc(paymentId) + @"</strong><br/>
        <span style='font-size:11px;color:#a08030;'>Save this for your records.</span>
      </div>
    </td>
  </tr>

  <!-- DELIVERY -->
  <tr>
    <td style='padding:18px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 10px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>Delivery Details</p>
      <table width='100%' cellpadding='0' cellspacing='0'>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;width:38%;'>Name</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(name) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;border-bottom:1px solid #f0f5eb;'>Mobile</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;border-bottom:1px solid #f0f5eb;'>" + HtmlEnc(mobile) + @"</td></tr>
        <tr><td style='font-size:13px;color:#6b8a56;padding:8px 0;'>City</td><td style='font-size:13px;font-weight:600;color:#1e3a0f;padding:8px 0;'>" + HtmlEnc(city) + @"</td></tr>
      </table>
    </td>
  </tr>

  <!-- WHAT'S NEXT -->
  <tr>
    <td style='padding:18px 32px 0;'>
      <p style='font-size:10px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#334f24;margin:0 0 12px;border-bottom:1px solid #ecf4e3;padding-bottom:8px;'>What Happens Next?</p>
      <table width='100%' cellpadding='0' cellspacing='0'>
        <tr>
          <td style='width:38px;vertical-align:top;padding:8px 0;border-bottom:1px solid #f0f5eb;'>
            <div style='width:26px;height:26px;border-radius:50%;background:#334f24;color:#fff;font-size:12px;font-weight:700;text-align:center;line-height:26px;'>1</div>
          </td>
          <td style='padding:8px 0 8px 10px;border-bottom:1px solid #f0f5eb;'>
            <strong style='font-size:13px;color:#1e3a0f;display:block;'>Order Verified</strong>
            <span style='font-size:12px;color:#6b8a56;'>Our team reviews your payment and details.</span>
          </td>
        </tr>
        <tr>
          <td style='width:38px;vertical-align:top;padding:8px 0;border-bottom:1px solid #f0f5eb;'>
            <div style='width:26px;height:26px;border-radius:50%;background:#334f24;color:#fff;font-size:12px;font-weight:700;text-align:center;line-height:26px;'>2</div>
          </td>
          <td style='padding:8px 0 8px 10px;border-bottom:1px solid #f0f5eb;'>
            <strong style='font-size:13px;color:#1e3a0f;display:block;'>Packed &amp; Dispatched</strong>
            <span style='font-size:12px;color:#6b8a56;'>Carefully packed and shipped within 1–2 business days.</span>
          </td>
        </tr>
        <tr>
          <td style='width:38px;vertical-align:top;padding:8px 0;'>
            <div style='width:26px;height:26px;border-radius:50%;background:#334f24;color:#fff;font-size:12px;font-weight:700;text-align:center;line-height:26px;'>3</div>
          </td>
          <td style='padding:8px 0 8px 10px;'>
            <strong style='font-size:13px;color:#1e3a0f;display:block;'>Delivered to You</strong>
            <span style='font-size:12px;color:#6b8a56;'>Tracking info sent via SMS/WhatsApp after dispatch.</span>
          </td>
        </tr>
      </table>
    </td>
  </tr>

  <!-- SUPPORT -->
  <tr>
    <td style='padding:18px 32px 28px;'>
      <div style='background:#f0f7e8;border:1px solid #c4dba8;border-radius:9px;padding:14px 18px;text-align:center;font-size:13px;color:#2e4d1a;'>
        Questions? Call or WhatsApp us at
        <a href='tel:+919535214033' style='color:#334f24;font-weight:700;text-decoration:none;'>+91 9535214033</a>
        &nbsp;·&nbsp;
        <a href='mailto:Sales@tamazglobal.com' style='color:#334f24;font-weight:700;text-decoration:none;'>Sales@tamazglobal.com</a>
      </div>
    </td>
  </tr>

  <!-- FOOTER -->
  <tr>
    <td style='background:#334f24;padding:16px 32px;text-align:center;'>
      <p style='margin:0 0 4px;font-size:13px;font-weight:700;color:#fff;'>Fast Weight Gain Capsules Advanced Formula</p>
      <p style='margin:0;font-size:11px;color:#b8d49a;'>Delivered with care across India &nbsp;·&nbsp; www.fastweightgaincapsules.in</p>
    </td>
  </tr>

</table>
</td></tr>
</table>";

        SendMail(email, subject, body);
    }

    // ═══════════════════════════════════════════
    // SHARED SMTP — exactly matching your existing config keys
    // ═══════════════════════════════════════════
    private static void SendMail(string toEmail, string subject, string htmlBody)
    {
        MailMessage mail = new MailMessage();
        mail.To.Add(toEmail);
        mail.From = new MailAddress(
                            ConfigurationManager.AppSettings["from"],
                            ConfigurationManager.AppSettings["fromName"]);
        mail.Subject = subject;
        mail.Body = htmlBody;
        mail.IsBodyHtml = true;

        SmtpClient smtp = new SmtpClient();
        smtp.Host = ConfigurationManager.AppSettings["host"];
        smtp.Port = Convert.ToInt32(ConfigurationManager.AppSettings["port"]);
        smtp.Credentials = new NetworkCredential(
                            ConfigurationManager.AppSettings["userName"],
                            ConfigurationManager.AppSettings["password"]);
        smtp.EnableSsl = Convert.ToBoolean(ConfigurationManager.AppSettings["enableSsl"]);
        smtp.Send(mail);
        mail.Dispose();
    }

    private static string HtmlEnc(string s)
    {
        return HttpUtility.HtmlEncode(s ?? "");
    }
}
