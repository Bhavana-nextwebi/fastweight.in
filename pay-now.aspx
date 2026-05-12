<%@ Page Title="Pay Now – Fast Weight Gain Capsules" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="pay-now.aspx.cs" Inherits="pay_now" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* ── PAY NOW PAGE ── */
        .pn-wrap {
            background: #f4f7f1;
            padding: 60px 0 80px;
            min-height: 70vh;
        }

        .pn-card {
            background: #fff;
            border-radius: 14px;
            border: 1px solid #d6e9bf;
            padding: 36px 32px;
            box-shadow: 0 4px 22px rgba(51,79,36,0.08);
            max-width: 560px;
            margin: 0 auto;
        }

        .pn-logo {
            text-align: center;
            margin-bottom: 24px;
        }

            .pn-logo img {
                max-height: 60px;
            }

        .pn-title {
            text-align: center;
            font-size: 22px;
            font-weight: 700;
            color: #1e3a0f;
            margin-bottom: 4px;
        }

        .pn-sub {
            text-align: center;
            font-size: 13px;
            color: #6b8a56;
            margin-bottom: 28px;
        }

        /* ── PRODUCT ROW ── */
        .pn-product-row {
            background: #f0f7e8;
            border: 1px solid #c4dba8;
            border-radius: 10px;
            padding: 16px 18px;
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 22px;
        }

        .pn-product-icon {
            font-size: 34px;
            flex-shrink: 0;
        }

        .pn-product-name {
            font-size: 15px;
            font-weight: 700;
            color: #1e3a0f;
        }

        .pn-product-desc {
            font-size: 12px;
            color: #6b8a56;
            margin-top: 2px;
        }

        .pn-product-price {
            margin-left: auto;
            font-size: 24px;
            font-weight: 700;
            color: #334f24;
            white-space: nowrap;
        }

        /* ── BREAKDOWN ── */
        .pn-breakdown {
            padding: 2px 0 18px;
        }

        .pn-brow {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: #527a38;
            padding: 7px 0;
            border-bottom: 1px solid #f0f5eb;
        }

            .pn-brow:last-child {
                border-bottom: none;
            }

            .pn-brow.total {
                font-size: 16px;
                font-weight: 700;
                color: #1e3a0f;
                border-top: 2px solid #334f24;
                border-bottom: none;
                padding-top: 12px;
                margin-top: 4px;
            }

        .pn-free {
            font-size: 11px;
            font-weight: 700;
            color: #2d7a2d;
            background: #e6f5e6;
            padding: 2px 9px;
            border-radius: 20px;
        }

        /* ── BUYER INFO ── */
        .pn-buyer {
            margin-bottom: 22px;
        }

        .pn-buyer-row {
            display: flex;
            gap: 8px;
            font-size: 13px;
            padding: 7px 0;
            border-bottom: 1px solid #f0f5eb;
            color: #1e3a0f;
        }

            .pn-buyer-row:last-child {
                border-bottom: none;
            }

        .pn-buyer-label {
            color: #6b8a56;
            min-width: 90px;
            flex-shrink: 0;
        }

        .pn-buyer-val {
            font-weight: 600;
        }

        .pn-divider {
            border: none;
            border-top: 1px solid #ecf4e3;
            margin: 18px 0;
        }

        /* ── RAZORPAY BUTTON WRAPPER ── */
        .pn-razorpay-wrap {
            text-align: center;
        }

            .pn-razorpay-wrap .razorpay-payment-button {
                width: 100%;
                background: #334f24;
                color: #fff;
                border: none;
                border-radius: 10px;
                padding: 15px 20px;
                font-size: 16px;
                font-weight: 700;
                cursor: pointer;
                box-shadow: 0 4px 16px rgba(51,79,36,.22);
                transition: background .2s, transform .15s;
                letter-spacing: .3px;
            }

                .pn-razorpay-wrap .razorpay-payment-button:hover {
                    background: #263d1a;
                    transform: translateY(-1px);
                }

        /* ── TRUST STRIP ── */
        .pn-trust {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 16px;
        }

        .pn-trust-item {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 11px;
            color: #6b8a56;
        }

            .pn-trust-item i {
                color: #334f24;
            }

        /* ── BACK LINK ── */
        .pn-back {
            display: block;
            text-align: center;
            margin-top: 14px;
            font-size: 13px;
            color: #6b8a56;
        }

            .pn-back:hover {
                color: #334f24;
            }

        @media(max-width:576px) {
            .pn-card {
                padding: 24px 16px;
            }

            .pn-product-row {
                flex-wrap: wrap;
            }

            .pn-product-price {
                margin-left: 0;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="pn-wrap">
        <div class="container">
            <div class="pn-card">

                <div class="pn-logo">
                    <img src="/assets/images/logo-new.png" alt="Fast Weight Gain Capsules" />
                </div>

                <h2 class="pn-title">Complete Your Payment</h2>
                <p class="pn-sub"><i class="fa fa-lock"></i>&nbsp;Secured by Razorpay &nbsp;·&nbsp; SSL Encrypted</p>

                <!-- PRODUCT -->
                <div class="pn-product-row">
                    <div class="pn-product-icon">💊</div>
                    <div>
                        <div class="pn-product-name"><%=strProductName %></div>
                        <div class="pn-product-desc">Fast Weight Gain Capsules Advanced Formula</div>
                    </div>
                    <div class="pn-product-price"><%=strPrice %></div>
                </div>

                <!-- BREAKDOWN -->
                <div class="pn-breakdown">
                    <div class="pn-brow"><span>Subtotal</span><span><%=strPrice %></span></div>
                    <div class="pn-brow"><span>Shipping</span><span class="pn-free">FREE</span></div>
                    <div class="pn-brow"><span>GST / Taxes</span><span>Included</span></div>
                    <div class="pn-brow total"><span>Total Payable</span><span><%=strPrice %></span></div>
                </div>

                <hr class="pn-divider" />

                <!-- BUYER DETAILS -->
                <div class="pn-buyer">
                    <div class="pn-buyer-row"><span class="pn-buyer-label">Name</span><span class="pn-buyer-val"><%=strBuyerName %></span></div>
                    <div class="pn-buyer-row"><span class="pn-buyer-label">Mobile</span><span class="pn-buyer-val"><%=strBuyerMobile %></span></div>
                    <div class="pn-buyer-row"><span class="pn-buyer-label">Email</span><span class="pn-buyer-val"><%=strBuyerEmail %></span></div>
                    <div class="pn-buyer-row"><span class="pn-buyer-label">City</span><span class="pn-buyer-val"><%=strBuyerCity %></span></div>
                </div>

                <!-- RAZORPAY FORM -->
                <div class="pn-razorpay-wrap">
                    <form action="payment-status.aspx" method="post">
                        <input type="hidden" name="buyerAmount" value="<%=strBuyerAmount %>" />
                        <script
                            src="https://checkout.razorpay.com/v1/checkout.js"
                            data-key="<%=strRazorKey %>"
                            data-amount="<%=strBuyerAmount %>"
                            data-currency="INR"
                            data-name="Fast Weight Gain Capsules"
                            data-description="<%=strProductName %>"
                            data-image="/assets/images/logo-new.png"
                            data-prefill.name="<%=strBuyerName %>"
                            data-prefill.email="<%=strBuyerEmail %>"
                            data-prefill.contact="<%=strBuyerMobile %>"
                            data-theme.color="#334f24">
          </script>
                        <input type="hidden" id="hidden1" name="hidden" value="hidden" />
                    </form>
                </div>

                <div class="pn-trust">
                    <div class="pn-trust-item"><i class="fa fa-shield"></i>Secure</div>
                    <div class="pn-trust-item"><i class="fa fa-credit-card"></i>UPI / Cards / NetBanking</div>
                    <div class="pn-trust-item"><i class="fa fa-mobile"></i>Wallets</div>
                </div>

                <a href="checkout.aspx" class="pn-back">← Back to Checkout</a>

            </div>
        </div>
    </div>

    <script>
        // Auto-trigger Razorpay on page load
        document.addEventListener('DOMContentLoaded', function () {
            var btn = document.querySelector('.razorpay-payment-button');
            if (btn) { btn.click(); }
        });
</script>
</asp:Content>
