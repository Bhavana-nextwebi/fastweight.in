<%@ Page Title="" Language="C#" MasterPageFile="~/masterpage.master" AutoEventWireup="true" CodeFile="404.aspx.cs" Inherits="_404" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .image-404 img {
            width: 40%;
            margin: auto;
            display: block;
            margin-bottom: 20px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- 404 Section Start -->
    <section class="section-404 section-lg-space">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="image-404">
                        <img src="/assets/images/404.jpg" class="img-fluid blur-up lazyload" alt="">
                    </div>
                </div>
                <div class="col-12">
                    <div class="contain-404 text-center mb-2">
                        <h3 class="text-content">The page you are looking for could not be found. The link to this
                            address may be outdated or we may have moved the since you last bookmarked it.</h3>
                        <a href="/" class="btn btn-success" role="button" style="margin:30px" aria-disabled="true">Home Page</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- 404 Section End -->
</asp:Content>

