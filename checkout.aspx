<%@ Page Title="Secure Checkout – Fast Weight Gain Capsules" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="checkout.aspx.cs" Inherits="checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* ── PAGE WRAP ── */
        .co-wrap {
            background: #f4f7f1;
            padding: 20px 0 80px;
            min-height: 75vh;
        }

        .co-page-title {
            font-size: 28px;
            font-weight: 700;
            color: #1e3a0f;
            margin-bottom: 4px;
        }

        .co-page-sub {
            font-size: 14px;
            color: #6b8a56;
            margin-bottom: 36px;
        }

            .co-page-sub span {
                margin: 0 6px;
                color: #bdd4a7;
            }

        /* ── FORM CARD ── */
        .co-card {
            background: #fff;
            border-radius: 14px;
            border: 1px solid #d6e9bf;
            padding: 34px 30px;
            box-shadow: 0 4px 22px rgba(51,79,36,0.07);
        }

        .co-section-label {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: #334f24;
            margin: 0 0 16px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ecf4e3;
        }

        /* ── PRODUCT SELECT ── */
        .co-select {
            width: 100%;
            border: 2px solid #c8e0b0;
            border-radius: 9px;
            padding: 12px 42px 12px 16px;
            font-size: 15px;
            font-weight: 600;
            color: #1e3a0f;
            background: #fafdf6;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23334f24' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 14px center;
            background-size: 18px;
            -webkit-appearance: none;
            appearance: none;
            cursor: pointer;
            transition: border-color .2s, box-shadow .2s;
            margin-bottom: 14px;
        }

            .co-select:focus {
                border-color: #334f24;
                box-shadow: 0 0 0 3px rgba(51,79,36,.12);
                outline: none;
            }

        /* ── PREVIEW STRIP ── */
        .co-preview {
            background: #f0f7e8;
            border: 1px solid #c4dba8;
            border-radius: 9px;
            padding: 14px 16px;
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 28px;
        }

        .co-preview-icon {
            font-size: 30px;
            flex-shrink: 0;
        }

        .co-preview-name {
            font-size: 14px;
            font-weight: 700;
            color: #1e3a0f;
        }

        .co-preview-desc {
            font-size: 12px;
            color: #6b8a56;
        }

        .co-preview-price {
            margin-left: auto;
            font-size: 22px;
            font-weight: 700;
            color: #334f24;
            white-space: nowrap;
        }

        /* ── FORM FIELDS ── */
        .co-card .form-group {
            margin-bottom: 18px;
        }

        .co-label {
            font-size: 13px;
            font-weight: 600;
            color: #2e4d1a;
            display: block;
            margin-bottom: 6px;
        }

            .co-label .req {
                color: #c0392b;
                margin-left: 2px;
            }

        .co-input {
            width: 100%;
            border: 1.5px solid #cde0b4;
            border-radius: 8px;
            padding: 11px 14px;
            font-size: 15px;
            color: #1e3a0f;
            background: #fafdf6;
            transition: border-color .2s, box-shadow .2s;
        }

            .co-input:focus {
                border-color: #334f24;
                box-shadow: 0 0 0 3px rgba(51,79,36,.1);
                outline: none;
                background: #fff;
            }

            .co-input::placeholder {
                color: #b0c89a;
            }

        textarea.co-input {
            resize: vertical;
            min-height: 88px;
        }

        .co-validator {
            font-size: 12px;
            color: #c0392b;
            display: block;
            margin-top: 3px;
        }

        /* ── SUMMARY CARD ── */
        .co-summary {
            background: #fff;
            border-radius: 14px;
            border: 1px solid #d6e9bf;
            padding: 28px 24px;
            box-shadow: 0 4px 22px rgba(51,79,36,0.07);
            position: sticky;
            top: 24px;
        }

            .co-summary h4 {
                font-size: 15px;
                font-weight: 700;
                color: #1e3a0f;
                margin-bottom: 18px;
                padding-bottom: 14px;
                border-bottom: 1px solid #ecf4e3;
            }

        .co-sum-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 14px 0;
            border-bottom: 1px solid #ecf4e3;
        }

        .co-sum-icon {
            width: 46px;
            height: 46px;
            background: #f0f7e8;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }

        .co-sum-meta {
            flex: 1;
        }

            .co-sum-meta strong {
                font-size: 14px;
                color: #1e3a0f;
                display: block;
                line-height: 1.4;
            }

            .co-sum-meta small {
                font-size: 12px;
                color: #6b8a56;
            }

        .co-sum-price {
            font-size: 15px;
            font-weight: 700;
            color: #334f24;
            white-space: nowrap;
            margin-left: auto;
            padding-left: 10px;
        }

        .co-breakdown {
            padding: 4px 0;
        }

        .co-brow {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: #527a38;
            padding: 7px 0;
        }

            .co-brow.sub {
                padding-top: 14px;
                margin-top: 4px;
                border-top: 1px solid #ecf4e3;
            }

            .co-brow.total {
                padding-top: 12px;
                margin-top: 6px;
                border-top: 2px solid #334f24;
                font-size: 17px;
                font-weight: 700;
                color: #1e3a0f;
            }

        .co-free {
            font-size: 11px;
            font-weight: 700;
            color: #2d7a2d;
            background: #e6f5e6;
            padding: 2px 9px;
            border-radius: 20px;
        }

        /* ── PAY BUTTON ── */
        .co-btn-pay {
            width: 100%;
            background: #334f24;
            color: #fff;
            border: none;
            border-radius: 10px;
            padding: 15px 20px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 20px;
            display: block;
            text-align: center;
            box-shadow: 0 4px 16px rgba(51,79,36,.22);
            transition: background .2s, transform .15s;
            letter-spacing: .3px;
        }

            .co-btn-pay:hover {
                background: #263d1a;
                transform: translateY(-1px);
                color: #fff;
            }

            .co-btn-pay:active {
                transform: translateY(0);
            }

        /* ── TRUST STRIP ── */
        .co-trust {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 14px;
        }

        .co-trust-item {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 11px;
            color: #6b8a56;
        }

            .co-trust-item i {
                color: #334f24;
            }

        /* ── GUARANTEE BAR ── */
        .co-guarantee {
            background: #f0f7e8;
            border: 1px solid #c4dba8;
            border-radius: 9px;
            padding: 12px 14px;
            margin-top: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12px;
            color: #2e4d1a;
            line-height: 1.5;
        }

            .co-guarantee i {
                font-size: 20px;
                color: #334f24;
                flex-shrink: 0;
            }

        @media(max-width:991px) {
            .co-summary {
                position: static;
                margin-top: 28px;
            }
        }

        @media(max-width:576px) {
            .co-card, .co-summary {
                padding: 22px 16px;
            }

            .co-preview {
                flex-wrap: wrap;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="co-wrap">
        <div class="container">

            <h2 class="co-page-title">Secure Checkout</h2>
            <p class="co-page-sub">
                <i class="fa fa-lock"></i>100% Safe &amp; Encrypted
     
                <span>·</span> Free Shipping Across India
   
            </p>

            <form runat="server">
                <asp:HiddenField ID="hdnProductId" runat="server" Value="1" />

                <div class="row">

                    <!-- ════ LEFT — FORM ════ -->
                    <div class="col-lg-7 col-md-12">
                        <div class="co-card">

                            <!-- SELECT PACK -->
                            <div class="co-section-label">Select Your Pack</div>

                            <asp:DropDownList ID="ddlProduct" runat="server"
                                CssClass="co-select"
                                onchange="onProductChange(this)">
                                <asp:ListItem Value="1" Text="1 Bottle – 90 Capsules  |  ₹2,500" />
                                <asp:ListItem Value="2" Text="2 Bottles – 180 Capsules  |  ₹4,400" />
                                <asp:ListItem Value="3" Text="3 Bottles – 270 Capsules  |  ₹6,000" />
                            </asp:DropDownList>

                            <div class="co-preview">
                                <div class="co-preview-icon">💊</div>
                                <div>
                                    <div class="co-preview-name" id="previewName">1 Bottle — 90 Capsules</div>
                                    <div class="co-preview-desc" id="previewDesc">Beginner pack · 1–2 month supply</div>
                                </div>
                                <div class="co-preview-price" id="previewPrice">₹2,500</div>
                            </div>

                            <!-- PERSONAL DETAILS -->
                            <div class="co-section-label">Your Details</div>

                            <div class="row">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="co-label">Full Name <span class="req">*</span></label>
                                        <asp:TextBox ID="txtName" runat="server" CssClass="co-input" MaxLength="100" placeholder="e.g. Rahul Sharma" />
                                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                                            ErrorMessage="Please enter your full name." Display="Dynamic" ForeColor="Red"
                                            CssClass="co-validator" ValidationGroup="Checkout" />
                                        <asp:RegularExpressionValidator ID="revName" runat="server" ControlToValidate="txtName"
                                            ValidationExpression="^[a-zA-Z ]{2,}$" ErrorMessage="Enter a valid name (letters only)."
                                            Display="Dynamic" ForeColor="Red" CssClass="co-validator" ValidationGroup="Checkout" />
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="co-label">Mobile Number <span class="req">*</span></label>
                                        <asp:TextBox ID="txtMobile" runat="server" CssClass="co-input" MaxLength="10" placeholder="10-digit number" />
                                        <asp:RequiredFieldValidator ID="rfvMobile" runat="server" ControlToValidate="txtMobile"
                                            ErrorMessage="Mobile number is required." Display="Dynamic" ForeColor="Red"
                                            CssClass="co-validator" ValidationGroup="Checkout" />
                                        <asp:RegularExpressionValidator ID="revMobile" runat="server" ControlToValidate="txtMobile"
                                            ValidationExpression="^[6-9][0-9]{9}$" ErrorMessage="Enter a valid 10-digit mobile number."
                                            Display="Dynamic" ForeColor="Red" CssClass="co-validator" ValidationGroup="Checkout" />
                                    </div>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="co-label">Email Address <span class="req">*</span></label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="co-input" MaxLength="150" placeholder="you@example.com" />
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                    ErrorMessage="Email address is required." Display="Dynamic" ForeColor="Red"
                                    CssClass="co-validator" ValidationGroup="Checkout" />
                                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                                    ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$" ErrorMessage="Enter a valid email address."
                                    Display="Dynamic" ForeColor="Red" CssClass="co-validator" ValidationGroup="Checkout" />
                            </div>

                            <div class="form-group">
                                <label class="co-label">City <span class="req">*</span></label>
                                <asp:TextBox ID="txtCity" runat="server" CssClass="co-input" MaxLength="100" placeholder="Your city" />
                                <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity"
                                    ErrorMessage="City is required." Display="Dynamic" ForeColor="Red"
                                    CssClass="co-validator" ValidationGroup="Checkout" />
                                <asp:RegularExpressionValidator ID="revCity" runat="server" ControlToValidate="txtCity"
                                    ValidationExpression="^[a-zA-Z ]{2,}$" ErrorMessage="Enter a valid city name."
                                    Display="Dynamic" ForeColor="Red" CssClass="co-validator" ValidationGroup="Checkout" />
                            </div>

                            <div class="form-group">
                                <label class="co-label">Delivery Address <span class="req">*</span></label>
                                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3"
                                    MaxLength="500" CssClass="co-input"
                                    placeholder="House / Flat No., Street, Area, Pincode" />
                                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress"
                                    ErrorMessage="Delivery address is required." Display="Dynamic" ForeColor="Red"
                                    CssClass="co-validator" ValidationGroup="Checkout" />
                            </div>

                        </div>
                    </div>
                    <!-- end left -->

                    <!-- ════ RIGHT — SUMMARY ════ -->
                    <div class="col-lg-5 col-md-12">
                        <div class="co-summary">

                            <h4>🛒 Order Summary</h4>

                            <div class="co-sum-item">
                                <div class="co-sum-icon">💊</div>
                                <div class="co-sum-meta">
                                    <strong id="sumName">1 Bottle — 90 Capsules</strong>
                                    <small id="sumDesc">Beginner pack · 1–2 month supply</small>
                                </div>
                                <div class="co-sum-price" id="sumPrice">₹2,500</div>
                            </div>

                            <div class="co-breakdown">
                                <div class="co-brow sub">
                                    <span>Subtotal</span><span id="sumSubtotal">₹2,500</span>
                                </div>
                                <div class="co-brow">
                                    <span>Shipping</span><span class="co-free">FREE</span>
                                </div>
                                <div class="co-brow">
                                    <span>GST / Taxes</span><span>Included</span>
                                </div>
                                <div class="co-brow total">
                                    <span>Total</span><span id="sumTotal">₹2,500</span>
                                </div>
                            </div>

                            <asp:Button ID="btnPayNow" runat="server"
                                Text="🔒  Pay Now with Razorpay"
                                CssClass="co-btn-pay"
                                ValidationGroup="Checkout"
                                OnClick="btnPayNow_Click"
                                UseSubmitBehavior="true" />

                            <div class="co-trust">
                                <div class="co-trust-item"><i class="fa fa-shield"></i>Secure Payment</div>
                                <div class="co-trust-item"><i class="fa fa-credit-card"></i>UPI / Cards / NetBanking</div>
                            </div>

                            <div class="co-guarantee">
                                <i class="fa fa-check-circle"></i>
                                <span><strong>100% Herbal &amp; Safe.</strong> No steroids. No side effects. Trusted by thousands across India.</span>
                            </div>

                        </div>
                    </div>

                </div>
            </form>

        </div>
    </div>

    <script>
        var productData = {
            '1': { name: '1 Bottle — 90 Capsules', desc: 'Beginner pack · 1–2 month supply', price: '₹2,500' },
            '2': { name: '2 Bottles — 180 Capsules', desc: 'Consistent users · 2–4 month supply', price: '₹4,400' },
            '3': { name: '3 Bottles — 270 Capsules', desc: 'Full transformation · 3–6 month supply', price: '₹6,000' }
        };
        function updateUI(id) {
            var p = productData[id]; if (!p) return;
            document.getElementById('previewName').textContent = p.name;
            document.getElementById('previewDesc').textContent = p.desc;
            document.getElementById('previewPrice').textContent = p.price;
            document.getElementById('sumName').textContent = p.name;
            document.getElementById('sumDesc').textContent = p.desc;
            document.getElementById('sumPrice').textContent = p.price;
            document.getElementById('sumSubtotal').textContent = p.price;
            document.getElementById('sumTotal').textContent = p.price;
            document.getElementById('<%= hdnProductId.ClientID %>').value = id;
        }
        function onProductChange(sel) { updateUI(sel.value); }
        window.addEventListener('DOMContentLoaded', function () {
            var params = new URLSearchParams(window.location.search);
            var pid = params.get('product');
            var ddl = document.getElementById('<%= ddlProduct.ClientID %>');
            if (pid && productData[pid]) {
                ddl.value = pid;
                document.getElementById('<%= hdnProductId.ClientID %>').value = pid;
            }
            updateUI(ddl.value);
        });
</script>
    <script>
        // ══════════════════════════════════════════
        //  FORM VALIDATION — checkout.aspx
        // ══════════════════════════════════════════

        // ── MOBILE ──
        // Accepts: +91 9535214033 / 91 9535214033 / 09535214033 / 9535214033
        function validateMobile(val) {
            var cleaned = val.replace(/\s+/g, '').replace(/-/g, '');
            // strip leading +91 / 91 / 0
            cleaned = cleaned.replace(/^(\+91|91|0)/, '');
            // must be 10 digits starting with 6-9
            return /^[6-9][0-9]{9}$/.test(cleaned);
        }

        // ── EMAIL ──
        function validateEmail(val) {
            return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(val.trim());
        }

        // ── CITY ──
        // Letters, spaces, dots, hyphens — min 2 chars
        // e.g. "Mumbai", "New Delhi", "St. Thomas"
        function validateCity(val) {
            return /^[a-zA-Z][a-zA-Z\s.\-]{1,}$/.test(val.trim());
        }

        // ── SHOW / HIDE error under a field ──
        function showError(fieldId, msg) {
            var field = document.getElementById(fieldId);
            var err = document.getElementById(fieldId + '_err');
            if (!err) {
                err = document.createElement('span');
                err.id = fieldId + '_err';
                err.className = 'co-validator';
                err.style.color = '#c0392b';
                err.style.fontSize = '12px';
                err.style.display = 'block';
                err.style.marginTop = '3px';
                field.parentNode.appendChild(err);
            }
            err.textContent = msg;
            field.style.borderColor = '#c0392b';
        }

        function clearError(fieldId) {
            var field = document.getElementById(fieldId);
            var err = document.getElementById(fieldId + '_err');
            if (err) err.textContent = '';
            field.style.borderColor = '';
        }

        // ── LIVE validation on blur ──
        document.addEventListener('DOMContentLoaded', function () {

            var mobileId = '<%= txtMobile.ClientID %>';
            var emailId = '<%= txtEmail.ClientID %>';
            var cityId = '<%= txtCity.ClientID %>';

            // MOBILE
            document.getElementById(mobileId).addEventListener('blur', function () {
                var v = this.value.trim();
                if (!v) {
                    showError(mobileId, 'Mobile number is required.');
                } else if (!validateMobile(v)) {
                    showError(mobileId, 'Enter a valid number — e.g. +91 9535214033 or 9535214033');
                } else {
                    clearError(mobileId);
                }
            });

            // EMAIL
            document.getElementById(emailId).addEventListener('blur', function () {
                var v = this.value.trim();
                if (!v) {
                    showError(emailId, 'Email address is required.');
                } else if (!validateEmail(v)) {
                    showError(emailId, 'Enter a valid email — e.g. you@example.com');
                } else {
                    clearError(emailId);
                }
            });

            // CITY
            document.getElementById(cityId).addEventListener('blur', function () {
                var v = this.value.trim();
                if (!v) {
                    showError(cityId, 'City is required.');
                } else if (!validateCity(v)) {
                    showError(cityId, 'Enter a valid city name — e.g. Mumbai, New Delhi');
                } else {
                    clearError(cityId);
                }
            });

            // ── FINAL CHECK on Pay Now button click ──
            var btn = document.getElementById('<%= btnPayNow.ClientID %>');
            if (btn) {
                btn.addEventListener('click', function (e) {
                    var mobileVal = document.getElementById(mobileId).value.trim();
                    var emailVal = document.getElementById(emailId).value.trim();
                    var cityVal = document.getElementById(cityId).value.trim();
                    var hasError = false;

                    if (!mobileVal || !validateMobile(mobileVal)) {
                        showError(mobileId, 'Enter a valid number — e.g. +91 9535214033 or 9535214033');
                        hasError = true;
                    } else { clearError(mobileId); }

                    if (!emailVal || !validateEmail(emailVal)) {
                        showError(emailId, 'Enter a valid email — e.g. you@example.com');
                        hasError = true;
                    } else { clearError(emailId); }

                    if (!cityVal || !validateCity(cityVal)) {
                        showError(cityId, 'Enter a valid city name — e.g. Mumbai, New Delhi');
                        hasError = true;
                    } else { clearError(cityId); }

                    if (hasError) e.preventDefault();
                });
            }
        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {

            var mobileId = '<%= txtMobile.ClientID %>';
            var emailId = '<%= txtEmail.ClientID %>';
            var cityId = '<%= txtCity.ClientID %>';

            // ── MOBILE ──
            // Only allow: digits, +, spaces — max 14 chars
            document.getElementById(mobileId).addEventListener('keypress', function (e) {
                var allowed = /[0-9\+\ ]/;
                if (!allowed.test(String.fromCharCode(e.which))) e.preventDefault();
            });
            // Also block paste of invalid chars
            document.getElementById(mobileId).addEventListener('input', function () {
                this.value = this.value.replace(/[^0-9\+\ ]/g, '').slice(0, 14);
            });

            // ── EMAIL ──
            // Block spaces only (everything else is valid in email)
            document.getElementById(emailId).addEventListener('keypress', function (e) {
                if (e.which === 32) e.preventDefault(); // no spaces
            });
            document.getElementById(emailId).addEventListener('input', function () {
                this.value = this.value.replace(/\s/g, '');
            });

            // ── CITY ──
            // Only letters, spaces, dots, hyphens
            document.getElementById(cityId).addEventListener('keypress', function (e) {
                var allowed = /[a-zA-Z\s.\-]/;
                if (!allowed.test(String.fromCharCode(e.which))) e.preventDefault();
            });
            document.getElementById(cityId).addEventListener('input', function () {
                this.value = this.value.replace(/[^a-zA-Z\s.\-]/g, '');
            });

        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var btn = document.getElementById('<%= btnPayNow.ClientID %>');
            if (btn) {
                btn.addEventListener('click', function () {
                    // Small delay to let ASP.NET validation run first
                    setTimeout(function () {
                        // Only change if page is actually valid
                        if (Page_IsValid !== false) {
                            btn.value = '⏳  Please Wait...';
                            btn.disabled = true;
                            btn.style.opacity = '0.75';
                            btn.style.cursor = 'not-allowed';
                        }
                    }, 50);
                });
            }
        });
</script>
</asp:Content>
