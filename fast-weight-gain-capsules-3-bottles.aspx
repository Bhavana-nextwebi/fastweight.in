<%@ Page Title="Fast Weight Gain Supplement for Men & Women" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="fast-weight-gain-capsules-3-bottles.aspx.cs" Inherits="fast_weight_gain_capsules_3_bottles" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <meta name="description" content="Buy 3 bottles of fast weight gain capsules for long-term results. Herbal weight gain capsules for men & women. Gain weight safely and effectively." />
    <script type="application/ld+json">
{
  "@context": "https://schema.org/",
  "@type": "Product",
  "name": "Fast Weight Gain upplement for Men & Women",
  "image": "https://www.fastweightgaincapsules.in/assets/images/Fast-Weight-Gain-Capsules-three.png",
  "description": "Herbal weight gain capsules for maximum long-term results. 3 bottle pack for full body transformation. Supports improved muscle mass, enhanced energy and stamina, and sustained healthy weight gain.",
  "brand": {
    "@type": "Brand",
    "name": "Fast Weight Gain Capsules"
  },
  "offers": {
    "@type": "Offer",
    "availability": "https://schema.org/InStock",
    "url": "https://www.fastweightgaincapsules.in/fast-weight-gain-capsules-3-bottles.aspx",
    "priceSpecification": [
      {
        "@type": "PriceSpecification",
        "price": "6000",
        "priceCurrency": "INR"
      } 
    ]
  }
}
    </script>
    <style>
        .product-page h1 {
            font-size: 32px;
            font-weight: 700;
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
                            <img src="assets/images/Fast-Weight-Gain-Capsules-three.png"
                                alt="Fast Weight Gain Capsules"
                                class="img-fluid main-product-img" />
                        </div>
                    </div>

                    <!-- RIGHT: PRODUCT DETAILS -->
                    <div class="col-md-6">
                        <h1>Fast Weight Gain Capsules</h1>
                        <h5>3 Bottles (270 Capsules)</h5>

                        <p>
                            Achieving your ideal body weight isn’t just about quick fixes—it requires consistency, the right nutrition, and proper support. Our fast weight gain capsules are developed to provide exactly that, helping your body gain weight in a healthy and sustainable way.
       
                        </p>

                        <ul class="key-benefits">
                            <li>✔ Improved muscle mass and body shape</li>
                            <li>✔ Enhanced energy and stamina</li>
                            <li>✔ Supports overall wellness</li>
                            <li>✔ Sustained healthy weight gain</li>
                        </ul>

                        <div class="d-flex align-items-center gap-4 p-2 price-wrap">
                            <a href="javascript:void(0)" class="price-text"><span class="currency-name">6000 ₹</span></a>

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
                            The 3 bottle pack (270 capsules) is the ultimate choice for those who are fully committed to transforming their body. This long-term plan ensures your body gets enough time to adapt, build, and maintain healthy weight gain.
                        </p>
                        <p>
                            These herbal weight gain capsules work deep within your system—enhancing appetite, improving digestion, and supporting muscle development—so you don’t just gain weight, but gain it in a balanced and proportionate way.
                If your goal is not just short-term results but a complete transformation with lasting confidence, this is the most powerful and recommended option.
                        </p>
                    </div>

                </div>

                <!-- HOW IT WORKS -->
                <div class="section pt-60 how-it-works">
                    <h2 class="text-center">How It Works</h2>

                    <div class="row text-center mt-30">

                        <div class="col-md-4">
                            <div class="box">
                                <i class="fa fa-cutlery"></i>
                                <h5>Boost Appetite</h5>
                                <p>Boost appetite consistently</p>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="box">
                                <i class="fa fa-heartbeat"></i>
                                <h5>Improve Digestion</h5>
                                <p>Natural healthy digestion</p>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="box">
                                <i class="fa fa-line-chart"></i>
                                <h5>Maintain Weight</h5>
                                <p>Help maintain long-term weight</p>
                            </div>
                        </div>

                    </div>
                </div>

                <!-- INGREDIENTS -->
                <div class="section pt-40 points-section">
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
                        <li>✔ Long-term users</li>
                        <li>✔ Maximum results</li>
                        <li>✔ Full transformation</li>
                    </ul>
                </div>
                <!-- CONCLUSION -->
                <div class="section pt-40">
                    <h2>Conclusion</h2>
                    <p>
                        If your goal is a complete and long-lasting body transformation, the 3 bottle pack of fast weight gain capsules is your ultimate solution.
                This extended plan allows your body to fully respond, ensuring stable, healthy weight gain with improved strength, confidence, and overall wellness.
                For maximum results and long-term benefits, this is the most recommended option.

               
           
                    </p>
                </div>

            </div>
        </div>
    </form>
</asp:Content>

