<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>CaseSheet</title>
        <style>
            body {
                background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1);
                background-size: 200% 200%;
                animation: gradientBG 15s ease infinite;
                font-family: Arial, sans-serif;
            }

            @keyframes gradientBG {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }

            h1 {
                color: #ff4444;
                text-align: center;
                margin-bottom: 40px;
                font-weight: 800;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            }

            table {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 30px;
                max-width: 600px;
                margin: 0 auto;
                border-collapse: separate;
                border-spacing: 0 10px;
            }

            td {
                padding: 20px;
                color: #333;
            }

            td:first-child {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                font-weight: 600;
                border-radius: 10px 0 0 10px;
                width: 40%;
            }

            td:last-child {
                background: #ffffff;
                border-radius: 0 10px 10px 0;
            }

            input[type="text"], textarea {
                width: 90%;
                padding: 10px 15px;
                border: none;
                border-radius: 15px;
                background: #ffffff;
                color: #333;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
                transition: all 0.3s ease;
            }

            textarea {
                resize: vertical;
                min-height: 80px;
            }

            input[type="text"]:focus, textarea:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(255,68,68,0.5);
                background: linear-gradient(45deg, #fff, #fffef0);
            }

            input[type="file"] {
                width: 100%;
                padding: 10px;
                color: #333;
            }

            select {
                width: 100%;
                padding: 10px 15px;
                border: none;
                border-radius: 15px;
                background: #ffffff;
                color: #333;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
                appearance: none;
                background-image: linear-gradient(45deg, transparent 50%, #ff8787 50%),
                                linear-gradient(135deg, #ff8787 50%, transparent 50%);
                background-position: calc(100% - 20px) center, calc(100% - 15px) center;
                background-size: 5px 5px, 5px 5px;
                background-repeat: no-repeat;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            select:hover {
                box-shadow: inset 0 0 8px rgba(0,0,0,0.15);
            }

            select:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(255,68,68,0.5);
                background: linear-gradient(45deg, #fff, #fffef0);
            }

            input[type="submit"], input[type="reset"] {
                padding: 12px 30px;
                margin: 0 15px;
                border: none;
                border-radius: 30px;
                text-decoration: none;
                transition: all 0.3s ease;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                cursor: pointer;
            }

            input[type="submit"] {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
            }

            input[type="submit"]:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(255,68,68,0.4);
            }

            input[type="reset"] {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
            }

            input[type="reset"]:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(69,183,209,0.4);
            }
        </style>
    </head>
    <body>
        <br /><br /><br /><br /><br />
        <form method="post" enctype="multipart/form-data" action="../Assets/ActionPage/ChargeSheetUploadAction.jsp">
            <h1 align="center">CaseSheet</h1>
            <table  align="center">
                <tr>
                    <td>CaseSheet Title</td>
                    <td>
                        <input type="text" name="txtcasesheetTitle" required/>
                    </td>       
                </tr>
                <tr>
                    <td>CaseSheet-Content</td>
                    <td>
                        <textarea name="txtCaseSheetContent" rows="2" cols="16" required></textarea>
                    </td>
                </tr>
                <tr>
                    <td>Category</td>
                    <td>
                        <select name="selCategory" id="selCategory" onchange="getCategory(this.value)" required>
                            <option>Category</option>
                            <%
                                String selectCategory = "select * from tbl_category";
                                ResultSet cs = con.selectCommand(selectCategory);
                                while (cs.next()) {
                            %>
                            <option value="<%= cs.getString("category_id")%>"><%= cs.getString("category_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Subcategory</td>
                    <td>
                        <select name="selSubCategory" id="selSubCategory" onchange="getSection(this.value)" required>
                            <option value="">Sub-Category</option>    
                        </select>
                    </td>
                </tr>      
                <tr>
                    <td>Section</td>
                    <td>
                        <select name="selSection" id="selSection" onchange="getSubsection(this.value)" required>
                            <option>Section</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Subsection</td>
                    <td>
                        <select name="selSubsection" id="selSubsection" required>
                            <option value="">Sub-Section</option>    
                        </select>
                    </td>
                </tr>      
                <tr>
                    <td>Article Tags</td>
                    <td>
                        <input type="text" name="txtArticleTags" required/>
                    </td>       
                </tr>
                <tr>
                    <td>Charge Sheet Number</td>
                    <td>
                        <input type="text" name="ChargeSheet number" required/>
                    </td>       
                </tr>
                <tr>
                    <td>Attachment</td>
                    <td>   
                        <input type="file" name="fileAttachment" required/>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" value="Submit">
                        <input type="reset" name="btnCancel" value="Cancel">
                    </td>
                </tr>
            </table>
        </form>
        <script src="../Assets/JQ/jQuery.js"></script>
        <script>
            function getCategory(cid) {
                $.ajax({
                    url: "../Assets/AjaxPages/AjaxCategory.jsp?cid=" + cid,
                    success: function(html) {
                        $("#selSubCategory").html(html);
                    }
                });
            }
        </script>
        
        <script>
            function getSection(sectionId) {
                $.ajax({
                    url: "../Assets/AjaxPages/AjaxSection.jsp?sectionId=" + sectionId,
                    success: function(html) {
                        $("#selSection").html(html);
                    }
                });
            }
        </script>   
        
        <script>
            function getSubsection(sid) {
                $.ajax({
                    url: "../Assets/AjaxPages/AjaxSubsection.jsp?sid=" + sid,
                    success: function(html) {
                        $("#selSubsection").html(html);
                    }
                });
            }
        </script>  
    </body>
</html>
<%@ include file="Foot.jsp" %>