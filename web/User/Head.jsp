<%-- 
    Document   : Head
    Created on : 16 Mar, 2025, 2:11:20 PM
    Author     : ASUS
--%>
<%@include file="SessionValidator.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>   
<html lang="en">
    <head>
        <title>Legalcare</title>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

        <link href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700,800,900" rel="stylesheet">

        <link rel="stylesheet" href="../Assets/Templates/Main/css/open-iconic-bootstrap.min.css">
        <link rel="stylesheet" href="../Assets/Templates/Main/css/animate.css">

        <link rel="stylesheet" href="../Assets/Templates/Main/css/owl.carousel.min.css">
        <link rel="stylesheet" href="../Assets/Templates/Main/css/owl.theme.default.min.css">
        <link rel="stylesheet" href="../Assets/Templates/Main/css/magnific-popup.css">

        <link rel="stylesheet" href="../Assets/Templates/Main/css/aos.css">

        <link rel="stylesheet" href="../Assets/Templates/Main/css/ionicons.min.css">

        <link rel="stylesheet" href="../Assets/Templates/Main/css/flaticon.css">
        <link rel="stylesheet" href="../Assets/Templates/Main/css/icomoon.css">
        <link rel="stylesheet" href="../Assets/Templates/Main/css/style.css">
    </head>
    <body>
        <nav class="navbar px-md-0 navbar-expand-lg navbar-dark ftco_navbar bg-dark ftco-navbar-light" id="ftco-navbar">
            <div class="container">
                <a class="navbar-brand" href="HomePage.jsp">Legalcare <span>A Law Firm Agency</span></a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#ftco-nav" aria-controls="ftco-nav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="oi oi-menu"></span> Menu
                </button>

                <div class="collapse navbar-collapse" id="ftco-nav">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item active"><a href="HomePage.jsp" class="nav-link">Home</a></li>
                        <li class="nav-item"><a href="MyProfile.jsp" class="nav-link">MyProfile</a></li>
                        <li class="nav-item"><a href="Enquiry.jsp" class="nav-link">Enquiry</a></li>
                        <li class="nav-item"><a href="ViewEnquiry.jsp" class="nav-link">ViewEnquiery</a></li>
                        <li class="nav-item"><a href="AssignedAssociate.jsp" class="nav-link">AssignedAssociate</a></li>
                        <li class="nav-item"><a href="ViewResponse.jsp" class="nav-link">Response</a></li>
                        <li class="nav-item"><a href="ViewBooking.jsp" class="nav-link">Booking</a></li>
                        <li class="nav-item"><a href="../Logout.jsp" class="nav-link">Logout</a></li>
                    </ul>
                </div>
            </div>
        </nav>
        <!-- END nav -->