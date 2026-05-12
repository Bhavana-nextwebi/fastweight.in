<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="blog-details.aspx.cs" Inherits="blog_details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>

        /*blogs page style start*/
        .blogs-header {
            background-color: #334F24;
        }
        .blogs-header h3{
            margin-bottom: 0px;
            padding-top: 30px;
            padding-bottom: 30px;
            color: #fff;
            font-size: 36px;
        }
        /*blogs lsits details style start*/
        .list-details{
            padding-top: 100px;
            padding-bottom: 80px;
        }
        .list-details-padding{
            padding-left: 240px;
            padding-right: 240px;
            transition: .3s;
            
            box-shadow: 3px 4px 15px #00000026;
            padding-bottom: 24px;
            margin-bottom: 55px;
        }
        .list-details-padding h6{
            background-color: #334F24;
            padding: 8px 8px 8px 20px;
            font-size: 16px;
            color: #fff;
            margin-bottom: 6px;
        }
        .list-details-content{
            margin-top: 20px;
        }
        .list-details-content h5{
            color: #000;
            font-size: 22px;
        }
        /*Ipad Landscape*/
        @media only screen and (min-width:992px) and (max-width:1199px) {
            .list-details-padding{
                 padding-left: 120px;
                 padding-right: 120px;
            }
        }
        /*Ipad Pro Portrait*/
        @media only screen and (min-width:768px) and (max-width:991px){
            .list-details-padding{
                 padding-left: 60px;
                 padding-right: 60px;
            }
        }
        /*Mobile Landscape*/
        @media only screen and (min-width:576px) and (max-width:767px){
            .list-details-padding{
                 padding-left: 20px;
                 padding-right: 20px;
            }
        }
         /*Mobile Portrait*/
         @media only screen and (max-width:479px){
              .list-details-padding{
                 padding-left: 20px;
                 padding-right:20px;
            }
         }




        

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

     <section class="blogs-header">
        <div class="container">
            <div class="row">
                <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12">
                    <h3>Product details</h3>
                </div>
            </div>
        </div>
    </section>



    <!--Blogs -list -details-->

    <section class="list-details">
        <div class="container">
            <div class="row">
                <div class="col-xl-12 col-lg-12 col-md-12 col-sm-12">
                    <div class="list-details-padding">
                        <img  src="./Blogs/blog-img.jpg" alt="" class="img-fluid"/>
                        <h6>26 Aug, 2022</h6>
                            <div class="list-details-content">
                                 <h4>heading</h4>
                                 <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                                <h5>sub heading</h5>
                                <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                                <h5>sub heading</h5>
                                <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                                <h5>sub heading</h5>
                                <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                                <h5>sub heading</h5>
                                <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                                <h5>sub heading</h5>
                                <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.</p>
                             </div>
                        </div>
                    </div>
                </div>
            </div>
        

    </section>

</asp:Content>

