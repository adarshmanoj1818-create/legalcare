<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assign Associate</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #fff;
            text-align: center;
            padding: 20px;
        }
        h1 {
            margin-bottom: 20px;
        }
        table {
            width: 80%;
            margin: auto;
            border-collapse: collapse;
            background: #fff;
            color: #333;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }
        td, th {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background: #2575fc;
            color: #fff;
        }
        select, input[type="submit"] {
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
        }
        select {
            width: 100%;
        }
        input[type="submit"] {
            background: #2575fc;
            color: white;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: #1a5bbd;
        }
        a {
            color: red;
            text-decoration: none;
            font-weight: bold;
        }
        a:hover {
            text-decoration: underline;
        }
        #statusMessage {
            margin-top: 20px;
            font-weight: bold;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <h1>Assign Associate</h1>
    <form id="assignForm">
        <table>
            <tr>
                <td>Associate</td>
                <td>
                    <select name="selAssociate" id="selAssociate" onchange="getType(this.value)">
                        <option>Select Associate</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Type</td>
                <td>
                    <select name="selType" id="selType">
                        <option>Select Type</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>User</td>
                <td>
                    <select name="selUser" id="selUser">
                        <option>Select User</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <input type="submit" name="btnSubmit" value="Assign">
                </td>
            </tr>
        </table>
    </form>
    
    <div id="statusMessage"></div>

    <script>
        function getType(associateId) {
            $.ajax({
                url: "../Assets/AjaxPages/AjaxType.jsp?associateId=" + associateId,
                success: function(html) {
                    $("#selType").html(html);
                }
            });
        }

        $(document).ready(function() {
            $("#assignForm").submit(function(event) {
                event.preventDefault();

                var associateId = $("#selAssociate").val();
                var typeId = $("#selType").val();
                var userId = $("#selUser").val();

                if (!associateId || !typeId || !userId) {
                    $("#statusMessage").html("Please select all fields.").css("color", "red");
                    return;
                }

                $.ajax({
                    url: "../Assets/AjaxPages/AjaxAssignAssociate.jsp",
                    type: "POST",
                    data: { associateId, typeId, userId },
                    success: function(response) {
                        $("#statusMessage").html("Successfully Assigned!").css("color", "green");
                    },
                    error: function() {
                        $("#statusMessage").html("Error assigning associate.").css("color", "red");
                    }
                });
            });
        });
    </script>
</body>
</html>
