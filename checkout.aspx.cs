using System;
using System.Collections.Generic;
using System.Web;

public partial class checkout : System.Web.UI.Page
{
    public class ProductInfo
    {
        public string Name { get; set; }
        public string PriceDisplay { get; set; }
        public int PriceInPaise { get; set; }
        public ProductInfo(string name, string priceDisplay, int priceInPaise)
        {
            Name = name;
            PriceDisplay = priceDisplay;
            PriceInPaise = priceInPaise;
        }
    }

    // Mirror the JS product data — prices match your website
    public static readonly Dictionary<string, ProductInfo> Products =
        new Dictionary<string, ProductInfo>
        {
            { "1", new ProductInfo("1 Bottle – 90 Capsules",   "Rs.2,500", 250000) },
            { "2", new ProductInfo("2 Bottles – 180 Capsules", "Rs.4,400", 440000) },
            { "3", new ProductInfo("3 Bottles – 270 Capsules", "Rs.6,000", 600000) }
        };

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Pre-select from query string: checkout.aspx?product=2
            string pid = Request.QueryString["product"];
            if (!string.IsNullOrEmpty(pid) && Products.ContainsKey(pid))
            {
                ddlProduct.SelectedValue = pid;
                hdnProductId.Value = pid;
            }
        }
    }

    protected void btnPayNow_Click(object sender, EventArgs e)
    {
        string productId = hdnProductId.Value;
        if (!Products.ContainsKey(productId)) productId = "1";

        ProductInfo product = Products[productId];

        // Save buyer details in Session — used by pay-now.aspx and payment-status.aspx
        Session["CheckoutName"] = txtName.Text.Trim();
        Session["CheckoutMobile"] = txtMobile.Text.Trim();
        Session["CheckoutEmail"] = txtEmail.Text.Trim();
        Session["CheckoutCity"] = txtCity.Text.Trim();
        Session["CheckoutAddress"] = txtAddress.Text.Trim();
        Session["CheckoutProduct"] = product.Name;
        Session["CheckoutPrice"] = product.PriceDisplay;
        Session["CheckoutAmount"] = product.PriceInPaise;   // paise for Razorpay

        Response.Redirect("pay-now.aspx");
    }
}
