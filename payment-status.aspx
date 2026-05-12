<%@ Page Title="Payment Status – Fast Weight Gain Capsules" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="payment-status.aspx.cs" Inherits="payment_status" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* ── PAYMENT STATUS PAGE ── */
        .ps-wrap {
            background: #f4f7f1;
            padding: 60px 0 90px;
            min-height: 70vh;
        }

        .ps-card {
            background: #fff;
            border-radius: 16px;
            border: 1px solid #d6e9bf;
            padding: 44px 36px;
            box-shadow: 0 6px 28px rgba(51,79,36,0.09);
            max-width: 560px;
            margin: 0 auto;
            text-align: center;
        }

        /* ── ICON ── */
        .ps-icon-wrap {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 38px;
            margin: 0 auto 22px;
        }

        .ps-icon-success {
            background: #e6f5e6;
            color: #2d7a2d;
        }

        .ps-icon-fail {
            background: #fdecea;
            color: #c0392b;
        }

        .ps-card h2 {
            font-size: 26px;
            font-weight: 700;
            color: #1e3a0f;
            margin-bottom: 6px;
        }

        .ps-card .ps-tagline {
            font-size: 14px;
            color: #6b8a56;
            margin-bottom: 28px;
        }

        /* ── ORDER DETAIL TABLE ── */
        .ps-details {
            background: #f4f7f1;
            border-radius: 10px;
            border: 1px solid #d6e9bf;
            padding: 6px 20px;
            margin-bottom: 24px;
            text-align: left;
        }

        .ps-detail-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 10px;
            padding: 10px 0;
            border-bottom: 1px solid #e8f0df;
            font-size: 14px;
        }

            .ps-detail-row:last-child {
                border-bottom: none;
            }

        .ps-detail-label {
            color: #6b8a56;
            flex-shrink: 0;
            min-width: 110px;
        }

        .ps-detail-value {
            font-weight: 600;
            color: #1e3a0f;
            text-align: right;
            word-break: break-all;
        }

        /* ── PAYMENT ID BADGE ── */
        .ps-payment-id {
            background: #fff9e6;
            border: 1px solid #f0d080;
            border-radius: 8px;
            padding: 11px 16px;
            font-size: 12px;
            color: #7a5c00;
            margin-bottom: 24px;
            word-break: break-all;
            text-align: left;
        }

            .ps-payment-id strong {
                display: block;
                margin-bottom: 2px;
                font-size: 13px;
            }

        /* ── DIVIDER ── */
        .ps-divider {
            border: none;
            border-top: 1px solid #ecf4e3;
            margin: 20px 0;
        }

        /* ── WHAT'S NEXT STEPS ── */
        .ps-steps {
            text-align: left;
            margin-bottom: 24px;
        }

            .ps-steps h5 {
                font-size: 12px;
                font-weight: 700;
                letter-spacing: 1.3px;
                text-transform: uppercase;
                color: #334f24;
                margin-bottom: 14px;
            }

        .ps-step {
            display: flex;
            gap: 14px;
            align-items: flex-start;
            padding: 10px 0;
            border-bottom: 1px solid #f0f5eb;
        }

            .ps-step:last-child {
                border-bottom: none;
            }

        .ps-step-num {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: #334f24;
            color: #fff;
            font-size: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .ps-step-text strong {
            font-size: 13px;
            color: #1e3a0f;
            display: block;
        }

        .ps-step-text span {
            font-size: 12px;
            color: #6b8a56;
        }

        /* ── BUTTONS ── */
        .ps-btn {
            display: inline-block;
            padding: 13px 32px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 15px;
            text-decoration: none;
            transition: background .2s, transform .15s;
            margin: 6px 4px;
        }

        .ps-btn-primary {
            background: #334f24;
            color: #fff;
            box-shadow: 0 4px 14px rgba(51,79,36,.2);
        }

            .ps-btn-primary:hover {
                background: #263d1a;
                transform: translateY(-1px);
                color: #fff;
            }

        .ps-btn-danger {
            background: #c0392b;
            color: #fff;
        }

            .ps-btn-danger:hover {
                background: #a93226;
                color: #fff;
            }

        /* ── SUPPORT ── */
        .ps-support {
            background: #f0f7e8;
            border: 1px solid #c4dba8;
            border-radius: 9px;
            padding: 14px 18px;
            margin-top: 18px;
            font-size: 13px;
            color: #2e4d1a;
        }

            .ps-support a {
                color: #334f24;
                font-weight: 700;
                text-decoration: none;
            }

                .ps-support a:hover {
                    text-decoration: underline;
                }

        @media(max-width:576px) {
            .ps-card {
                padding: 28px 16px;
            }

            .ps-detail-row {
                flex-direction: column;
                gap: 2px;
            }

            .ps-detail-value {
                text-align: left;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="ps-wrap">
        <div class="container">
            <div class="ps-card">

                <!-- ════ SUCCESS ════ -->
                <asp:Panel ID="pnlSuccess" runat="server" Visible="false">

                    <div class="ps-icon-wrap ps-icon-success">✓</div>
                    <h2>Payment Successful!</h2>
                    <p class="ps-tagline">Thank you! Your order is confirmed. Check your email for details.</p>

                    <!-- Payment ID -->
                    <div class="ps-payment-id">
                        <strong>Razorpay Payment ID</strong>
                        <asp:Literal ID="litPaymentId" runat="server" />
                    </div>

                    <!-- Order details -->
                    <div class="ps-details">
                        <div class="ps-detail-row">
                            <span class="ps-detail-label">Name</span>
                            <span class="ps-detail-value">
                                <asp:Literal ID="litName" runat="server" /></span>
                        </div>
                        <div class="ps-detail-row">
                            <span class="ps-detail-label">Product</span>
                            <span class="ps-detail-value">
                                <asp:Literal ID="litProduct" runat="server" /></span>
                        </div>
                        <div class="ps-detail-row">
                            <span class="ps-detail-label">Amount Paid</span>
                            <span class="ps-detail-value">
                                <asp:Literal ID="litAmount" runat="server" /></span>
                        </div>
                        <div class="ps-detail-row">
                            <span class="ps-detail-label">Delivery City</span>
                            <span class="ps-detail-value">
                                <asp:Literal ID="litCity" runat="server" /></span>
                        </div>
                        <div class="ps-detail-row">
                            <span class="ps-detail-label">Shipping</span>
                            <span class="ps-detail-value" style="color: #2d7a2d; font-weight: 700;">FREE &nbsp;·&nbsp; 4–7 Business Days</span>
                        </div>
                    </div>

                    <hr class="ps-divider" />

                    <!-- What's Next -->
                    <div class="ps-steps">
                        <h5>What Happens Next?</h5>
                        <div class="ps-step">
                            <div class="ps-step-num">1</div>
                            <div class="ps-step-text">
                                <strong>Order Verified</strong>
                                <span>Our team reviews your payment and details within a few hours.</span>
                            </div>
                        </div>
                        <div class="ps-step">
                            <div class="ps-step-num">2</div>
                            <div class="ps-step-text">
                                <strong>Packed &amp; Dispatched</strong>
                                <span>Your capsules are carefully packed and shipped within 1–2 days.</span>
                            </div>
                        </div>
                        <div class="ps-step">
                            <div class="ps-step-num">3</div>
                            <div class="ps-step-text">
                                <strong>Delivered to Your Door</strong>
                                <span>Tracking info sent via SMS/WhatsApp once dispatched.</span>
                            </div>
                        </div>
                    </div>

                    <a href="/Default.aspx" class="ps-btn ps-btn-primary">🏠 &nbsp;Back to Home</a>

                    <div class="ps-support">
                        Need help? Call or WhatsApp us —
         
                        <a href="tel:+919535214033">+91 9535214033</a> &nbsp;·&nbsp;
         
                        <a href="mailto:Sales@tamazglobal.com">Sales@tamazglobal.com</a>
                    </div>

                </asp:Panel>

                <!-- ════ FAILURE ════ -->
                <asp:Panel ID="pnlFail" runat="server" Visible="false">

                    <div class="ps-icon-wrap ps-icon-fail">✗</div>
                    <h2>Payment Failed</h2>
                    <p class="ps-tagline">Something went wrong with your payment. No amount has been deducted.</p>

                    <a href="checkout.aspx" class="ps-btn ps-btn-danger">↩ &nbsp;Try Again</a>
                    &nbsp;
       
                    <a href="/Default.aspx" class="ps-btn ps-btn-primary">🏠 &nbsp;Home</a>

                    <div class="ps-support" style="margin-top: 24px;">
                        Facing issues? Reach us at
         
                        <a href="tel:+919535214033">+91 9535214033</a> &nbsp;·&nbsp;
         
                        <a href="mailto:Sales@tamazglobal.com">Sales@tamazglobal.com</a>
                    </div>

                </asp:Panel>

            </div>
        </div>
    </div>
</asp:Content>
