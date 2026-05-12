<%@ Page Title="Fast Weight Gain Tablets for Men & Women" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="fast-weight-gain-capsules-2-bottles.aspx.cs" Inherits="fast_weight_gain_capsules_2_bottles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <meta name="description" content="Buy 2 bottles of fast weight gain capsules for faster results. Best weight gain supplement for men & women. Boost appetite & gain weight naturally." />
    <script type="application/ld+json">
{
  "@context": "https://schema.org/",
  "@type": "Product",
  "name": "Fast Weight Gain Tablets for Men & Women", 
  "image": "https://www.fastweightgaincapsules.in/assets/images/Fast-Weight-Gain-Capsules-two.jpg",
  "description": "Best weight gain supplement for men and women. 2 bottle pack for faster results. Supports healthy weight gain, improved muscle mass, boosted energy and stamina, and better digestion and metabolism.",
  "brand": {
    "@type": "Brand",
    "name": "Fast Weight Gain Capsules"
  },
  "offers": {
    "@type": "Offer",
    "availability": "https://schema.org/InStock",
    "url": "https://www.fastweightgaincapsules.in/fast-weight-gain-capsules-2-bottles.aspx",
    "priceSpecification": [
      {
        "@type": "PriceSpecification",
        "price": "4400",
        "priceCurrency": "INR"
      } 
    ]
  }
}
    </script>
    <style>
        .product-page h1 {
            font-size: 32px;
            font-weight: 500;
        }

        .key-benefits {
            list-style: none;
            padding: 0;
        }

            .key-benefits li {
                margin-bottom: 8px;
                font-size: 16px;
            }

        .btn-book {
            display: inline-block;
            background: #334f24;
            color: #fff;
            padding: 12px 25px;
            border-radius: 5px;
            text-decoration: none;
            margin-top: 15px;
        }

            .btn-book:hover {
                background: #334f24;
            }

        .box {
            padding: 25px;
            border: 1px solid #eee;
            border-radius: 8px;
            transition: 0.3s;
        }

            .box:hover {
                box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
            }

            .box i {
                font-size: 30px;
                color: #ff4d4d;
                margin-bottom: 10px;
            }

        .section h2 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .large {
            padding: 15px 40px;
            font-size: 18px;
        }

        .product-image {
            padding: 20px;
            background: #fff;
            border-radius: 10px;
        }

        .main-product-img {
            max-height: 400px;
            object-fit: contain;
        }

        @media (max-width: 768px) {
            .main-product-img {
                max-height: 250px;
            }
        }

        .how-it-works h5 {
            font-size: 22px;
            margin-top: 10px;
            line-height: 1.3;
        }

        .points-section h2 {
            display: flex;
            align-items: center;
            font-size: 22px;
        }

            .points-section h2 i {
                margin-right: 10px;
                color: #ffffff;
                background: #334f24d9;
                padding: 12px;
                border-radius: 6px;
                font-size: 16px;
            }

        .pt-20 {
            padding-top: 20px;
        }

        .dosage p {
            margin-bottom: 0px !important;
        }

        .price-text {
            color: black;
            font-weight: bold;
            text-decoration: none;
            font-size: 20px;
            /* background: #0080000f; */
            padding: 6px 12px;
            /* border-radius: 6px; */
            border-right: 1px solid #80808070;
            display: flex;
            align-items: center;
            gap: 6px;
        }

            .price-text:hover {
                color: black;
            }

        .price-wrap {
            border: 1px solid #80808070;
            border-radius: 6px;
            width: max-content;
        }

        .currency-name {
            font-size: 14px;
            color: #333333;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <form runat="server">

    <div class="product-page pt-80 pb-80">
        <div class="container">

            <!-- HERO SECTION -->
            <div class="row align-items-center">

                <!-- LEFT: SINGLE IMAGE -->
                <div class="col-md-6 text-center">
                    <div class="product-image">
                        <img src="assets/images/Fast-Weight-Gain-Capsules-two.jpg"
                            alt="Fast Weight Gain Capsules 2 Bottles"
                            class="img-fluid main-product-img" />
                    </div>
                </div>

                <!-- RIGHT: PRODUCT DETAILS -->
                <div class="col-md-6">
                    <h1>Fast Weight Gain Capsules</h1>
                    <h5>2 Bottles (180 Capsules)</h5>

                    <p>
                        If you've already tried gaining weight but haven't seen consistent results, it's time to take a smarter and more effective approach. Our fast weight gain capsules are specially designed to help your body gain weight naturally—without relying on harmful chemicals or shortcuts.
                    </p>

                    <ul class="key-benefits">
                        <li>✔ Faster healthy weight gain</li>
                        <li>✔ Improved muscle mass</li>
                        <li>✔ Boosted energy and stamina</li>
                        <li>✔ Better digestion and metabolism</li>
                    </ul>
                    <div class="d-flex align-items-center gap-4 p-2 price-wrap">

                        <a href="javascript:void(0)" class="price-text"><span class="currency-name">4400 ₹</span></a>

                       <asp:Button
    ID="btnBuyNow"
    runat="server"
    Text="Buy Now"
    CssClass="btn-buy-now"
    OnClick="btnBuyNow_Click" />
                    </div>
                </div>

                <div class="col-12 mt-5">
                    <p>
                        The 2 bottle pack (180 capsules) is created for individuals who are serious about achieving visible progress. With continuous usage, this best weight gain supplement helps your body build healthy mass, improve energy levels, and enhance overall body structure.
                    </p>
                    <p>
                        Unlike short-term solutions, these weight gain capsules for men and women work by improving your appetite, digestion, and nutrient absorption over time—ensuring steady and noticeable transformation.
                This pack is perfect if you want faster results, better consistency, and real changes you can see and feel.
                    </p>
                </div>

            </div>

            <!-- WHY CHOOSE 2 BOTTLES -->
            <%-- <div class="section pt-40 points-section">
            <h2><i class="fa fa-star"></i> Why Choose 2 Bottles?</h2>
            <ul>
                <li>✔ Ensures continuous results</li>
                <li>✔ Better value for money</li>
                <li>✔ Recommended for visible transformation</li>
            </ul>
        </div>--%>

            <!-- KEY BENEFITS -->
            <div class="section pt-60 how-it-works">
                <h2 class="text-center">How it works</h2>

                <div class="row text-center mt-30">

                    <div class="col-md-3">
                        <div class="box">
                            <i class="fa fa-balance-scale"></i>
                            <h5>Faster Healthy Weight Gain</h5>
                            <p>Supports faster and balanced weight gain without unhealthy fat.</p>
                        </div>
                    </div>

                    <div class="col-md-3">
                        <div class="box">
                            <i class="fa fa-male"></i>
                            <h5>Improved Muscle Mass</h5>
                            <p>Supports lean muscle growth for a fuller, stronger physique.</p>
                        </div>
                    </div>

                    <div class="col-md-3">
                        <div class="box">
                            <i class="fa fa-bolt"></i>
                            <h5>Energy & Stamina</h5>
                            <p>Boosts daily energy levels and improves overall stamina.</p>
                        </div>
                    </div>

                    <div class="col-md-3">
                        <div class="box">
                            <i class="fa fa-heartbeat"></i>
                            <h5>Better Digestion & Metabolism</h5>
                            <p>Enhances metabolism and nutrient absorption in the body.</p>
                        </div>
                    </div>

                </div>
            </div>


            <!-- INGREDIENTS -->
            <div class="section pt-20 points-section">
                <h2><i class="fa fa-leaf"></i>Ingredients</h2>
                <p>
                    Ashwagandha, Safed Musli, Shatavari, Dandelion Root, Licorice Root, Chamomile
                </p>
            </div>

            <!-- DOSAGE -->
            <div class="section pt-20 points-section dosage">
                <h2><i class="fa fa-medkit"></i>Dosage</h2>
                <p>Men: 2–3 capsules daily</p>
                <p>Women: 1–2 capsules daily</p>
            </div>

            <!-- BEST FOR -->
            <div class="section pt-20 points-section">
                <h2><i class="fa fa-users"></i>Best For</h2>
                <ul>
                    <li>✔ Consistent users</li>
                    <li>✔ Faster results</li>
                    <li>✔ Medium-term transformation</li>
                </ul>
            </div>

            <!-- CONCLUSION -->
            <div class="section pt-40">
                <h2>Conclusion</h2>
                <p>
                    For those who are serious about seeing real progress, the 2 bottle pack of fast weight gain capsules offers the perfect balance of value and results.
                With consistent use, this best weight gain supplement helps you achieve noticeable improvements in weight, energy, and overall body shape.
                If you're ready to move beyond trial and want visible transformation, this is the smart choice.
                </p>
            </div>

            <!-- BOTTOM CTA -->
           

        </div>
    </div>
        </form>
</asp:Content>
