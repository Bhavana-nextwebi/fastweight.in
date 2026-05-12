<%@ Page Title="Fast Weight Gain Pills for Men & Women" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="fast-weight-gain-capsules-1-bottle.aspx.cs" Inherits="fast_weight_gain_capsules_1_bottle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <meta name="description" content="Buy weight gain capsules for men and women. Boost appetite, support healthy weight gain, and get 90 capsules with fast delivery." />
    <script type="application/ld+json">
{
  "@context": "https://schema.org/",
  "@type": "Product",
  "name": "Fast Weight Gain Pills for Men & Women",
  "image": "https://www.fastweightgaincapsules.in/assets/images/Fast-Weight-Gain-Capsules-one.jpg",
  "description": "Herbal weight gain capsules for men and women. Supports healthy weight gain, boosts appetite, improves digestion, and enhances energy and stamina. 90 capsules per bottle.",
  "brand": {
    "@type": "Brand",
    "name": "Fast Weight Gain Capsules"
  },
  "offers": {
    "@type": "Offer",
    "availability": "https://schema.org/InStock",
    "url": "https://www.fastweightgaincapsules.in/fast-weight-gain-capsules-1-bottle.aspx",
    "priceSpecification": [
      {
        "@type": "PriceSpecification",
        "price": "2500",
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

        .btn-buy-now {
            display: inline-block;
            background: #334f24;
            color: #fff;
            padding: 10px 20px;
            border-radius: 5px;
            border: none;
            font-size: 16px;
            cursor: pointer;
        }

            .btn-buy-now:hover {
                background: #2b421e;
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
                            <img src="assets/images/Fast-Weight-Gain-Capsules-one.jpg"
                                alt="Fast Weight Gain Capsules"
                                class="img-fluid main-product-img" />
                        </div>
                    </div>

                    <!-- RIGHT: PRODUCT DETAILS -->
                    <div class="col-md-6">
                        <h1>Fast Weight Gain Capsules</h1>
                        <h5>1 Bottle (90 Capsules)</h5>

                        <p>
                            Gaining weight can be just as challenging as losing it—especially if you have a fast metabolism or low appetite. Many people struggle for years, trying different diets and workouts but still seeing little to no results. That’s where our fast weight gain capsules come in.
       
                        </p>

                        <ul class="key-benefits">
                            <li>✔ Supports healthy weight gain</li>
                            <li>✔ Boosts appetite</li>
                            <li>✔ Improves digestion</li>
                            <li>✔ Enhances energy & stamina</li>
                        </ul>
                        <div class="d-flex align-items-center gap-4 p-2 price-wrap">
                            <a href="javascript:void(0)" class="price-text"><span class="currency-name">2500 ₹</span></a>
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
                            Carefully formulated with powerful natural ingredients, these herbal weight gain capsules are designed to support your body from within. Instead of forcing unhealthy fat gain, they help improve appetite, digestion, and nutrient absorption—so your body can gain weight the right way.
                        </p>
                        <p>
                            The 1 bottle pack (90 capsules) is perfect for beginners who want to experience the benefits of a safe and effective weight gain solution without making a long-term commitment. It allows you to understand how your body responds while taking the first step toward a healthier, fuller physique.
                If you're looking for a simple, natural, and beginner-friendly way to start your journey, this is the ideal place to begin.
                        </p>
                    </div>

                </div>

                <!-- HOW IT WORKS -->
                <div class="section pt-60 how-it-works">
                    <h2 class="text-center">How it works</h2>

                    <div class="row text-center mt-30">

                        <div class="col-md-3">
                            <div class="box">
                                <i class="fa fa-balance-scale"></i>
                                <h5>Healthy Weight Gain</h5>
                                <p>Supports natural and balanced weight gain without unhealthy fat.</p>
                            </div>
                        </div>

                        <div class="col-md-3">
                            <div class="box">
                                <i class="fa fa-cutlery"></i>
                                <h5>Boosts Appetite</h5>
                                <p>Helps increase hunger naturally for better food intake.</p>
                            </div>
                        </div>

                        <div class="col-md-3">
                            <div class="box">
                                <i class="fa fa-heartbeat"></i>
                                <h5>Improves Digestion</h5>
                                <p>Enhances metabolism and nutrient absorption in the body.</p>
                            </div>
                        </div>

                        <div class="col-md-3">
                            <div class="box">
                                <i class="fa fa-bolt"></i>
                                <h5>Energy & Stamina</h5>
                                <p>Boosts daily energy levels and improves overall stamina.</p>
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
                        <li>✔ Beginners</li>
                        <li>✔ Short-term use</li>
                    </ul>
                </div>




                <!-- CONCLUSION -->
                <div class="section pt-40">
                    <h2>Conclusion</h2>
                    <p>
                        If you’re just starting your journey and want a safe way to test results, the fast weight gain capsules (1 bottle pack) is the perfect choice. It helps your body adapt naturally while improving appetite and digestion.
                This is ideal for beginners who want to experience the benefits of herbal weight gain capsules without committing to a long-term plan.
                Start small, stay consistent, and take the first step toward a healthier, more confident you.
           
                    </p>
                </div>

            </div>
        </div>
    </form>
</asp:Content>

