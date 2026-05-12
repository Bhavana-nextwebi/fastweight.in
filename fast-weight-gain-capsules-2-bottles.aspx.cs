using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class fast_weight_gain_capsules_2_bottles : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnBuyNow_Click(object sender, EventArgs e)
    {
        Response.Redirect("checkout.aspx?product=2", false);
    }
}