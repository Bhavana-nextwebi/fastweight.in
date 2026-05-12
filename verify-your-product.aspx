<%@ Page Title="Verify Your Product | Check authencity of your product" Language="C#" MasterPageFile="./MasterPage.master" AutoEventWireup="true" CodeFile="verify-your-product.aspx.cs" Inherits="verify_your_product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="rs-contact contact-style1 contact-modify1 pt-120 pb-120 md-pt-80 md-pb-80 bg-light">
				<div class="container">
					<div class="row justify-content-center">
						
						<div class="col-lg-6">
							<!-- Contact Start -->
							<div class="contact-section">
								<div class="sec-title mb-10 text-center">
									
									<h2 class="title title3">
										Verify Your Product

									</h2>
									<span class="sub-text sub-text2">Please Enter Your Product Verification Code</span>
								</div>
	                            <div class="contact-wrap">
	                                <div id="form-messages"></div>
	                                <form id="contact-form" method="post" action="#">
	                                    <fieldset>
	                                        <div class="row ">
	                                            <div class="col-lg-12 col-md-12 col-sm-12 mb-20 text-center">
	                                                <input class="from-control text-center" type="text" id="name" name="name" placeholder="XXX XXX" required="">
	                                            </div> 
	                                          
	                                        </div>
	                                        <div class="btn-part text-center">                                            
                                                <div class="form-group mb-0">
                                                    <input class="readon details form-submit" type="submit" value="Verify">
                                                </div>
                                            </div> 
	                                    </fieldset>
	                                </form> 
	                            </div>
	                        </div>
							<!-- Contact End -->
						</div>
					</div>
				</div>
			</div>

	<div class="rs-team team-style1 our-team-style1 pt-80 pb-80 md-pt-80 md-pb-80">
				<div class="container">
					
					<div class="row">

						<div class="col-lg-4 col-md-6 md-mb-30">
							<div class="team-inner-wrap">
								<div class="image-wrap">
									<a href="#!">
										<img src="assets/images/1.png" />
									</a>
								</div>

							</div>
						</div>
						<div class="col-lg-4 col-md-6 sm-mb-30">
							<div class="team-inner-wrap">
								<div class="image-wrap">
									<a href="#!">
										<img src="assets/images/2.png" />
									</a>
								</div>

							</div>
						</div>
						<div class="col-lg-4 col-md-6">
							<div class="team-inner-wrap">
								<div class="image-wrap">
									<img src="assets/images/3.png" />
								</div>

							</div>
						</div>
						<div id="rs-about"></div>
					</div>
					
				
				</div>
			</div>
</asp:Content>

