using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;

public partial class capcha : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Response.Clear();
        //int height = 30;
        //int width = 100;
        //Bitmap bmp = new Bitmap(width, height);

        //RectangleF rectf = new RectangleF(10, 5, 0, 0);

        //Graphics g = Graphics.FromImage(bmp);
        //g.Clear(Color.White);
        //g.SmoothingMode = SmoothingMode.AntiAlias;
        //g.InterpolationMode = InterpolationMode.HighQualityBicubic;
        //g.PixelOffsetMode = PixelOffsetMode.HighQuality;
        //g.DrawString(Session["captcha"].ToString(), new Font("Thaoma", 12, FontStyle.Italic), Brushes.Green, rectf);
        //g.DrawRectangle(new Pen(Color.Red), 1, 1, width - 2, height - 2);
        //g.Flush();
        //Response.ContentType = "image/jpeg";
        //bmp.Save(Response.OutputStream, ImageFormat.Jpeg);
        //g.Dispose();
        //bmp.Dispose();


        Color brushColor = System.Drawing.Color.Blue;

        Bitmap objBitmap = new System.Drawing.Bitmap(100, 40);


        Graphics objGraphics = System.Drawing.Graphics.FromImage(objBitmap);
        objGraphics.Clear(Color.Transparent);

        // Creating object for Font class
        Font objFont = new Font("Times New Roman", 16, FontStyle.Regular);

        string inputNumberString = "";
        Random r = new Random();
        int a = r.Next(1, 9);
        int b = r.Next(1, 9);

        int c = a + b;

        inputNumberString = a.ToString() + " + " + b.ToString() + " = ? ";

        //Storing the captcha value in the session
        Session["captcha"] = c.ToString();

        SolidBrush myBrush = new SolidBrush(brushColor);

        objGraphics.DrawString(inputNumberString, objFont, myBrush, 3, 3);
        //objGraphics.DrawRectangle(new Pen(Color.Red), 1, 1, 130, 45);
        //Adding the content type
        Response.ContentType = "image/png";

        System.IO.MemoryStream mem = new MemoryStream();

        //Saving the bitmap image
        objBitmap.Save(mem, ImageFormat.Png);

        //Writing the image to output screen
        mem.WriteTo(Response.OutputStream);

        // Disposing Font Object
        objFont.Dispose();

        // Disposing Graphics Object
        objGraphics.Dispose();

        // Disposing Bitmap Object
        objBitmap.Dispose();
    }
}