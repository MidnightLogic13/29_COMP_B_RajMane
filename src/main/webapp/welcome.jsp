<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
    <style>
        body { font-family: Arial; background:#f2f2f2; }
        .box {
            width:300px; margin:100px auto; padding:20px;
            background:white; border-radius:8px;
            text-align:center;
        }
    </style>
</head>
<body>

<div class="box">
    <h2>Welcome <%= username %></h2>

    <form action="LogoutServlet" method="post">
        <input type="submit" value="Logout">
    </form>
</div>

</body>
</html>
