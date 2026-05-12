using System;
using System.Configuration;
using System.Web;

public partial class pay_now : System.Web.UI.Page
{
    // Exposed to .aspx markup
    public string strBuyerName = "";
    public string strBuyerEmail = "";
    public string strBuyerMobile = "";
    public string strBuyerCity = "";
    public string strProductName = "";
    public string strPrice = "";
    public string strBuyerAmount = "0";
    public string strRazorKey = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        // If Session is empty, redirect back to checkout
        if (Session["CheckoutName"] == null)
        {
            Response.Redirect("checkout.aspx");
            return;
        }

        strBuyerName = Session["CheckoutName"].ToString();
        strBuyerEmail = Session["CheckoutEmail"].ToString();
        strBuyerMobile = Session["CheckoutMobile"].ToString();
        strBuyerCity = Session["CheckoutCity"].ToString();
        strProductName = Session["CheckoutProduct"].ToString();
        strPrice = Session["CheckoutPrice"].ToString();
        strBuyerAmount = Session["CheckoutAmount"].ToString();   // paise
        strRazorKey = ConfigurationManager.AppSettings["razorid"];
    }
}
