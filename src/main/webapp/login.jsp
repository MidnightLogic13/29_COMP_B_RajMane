<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body { font-family: Arial; background:#f2f2f2; }
        .box {
            width:300px; margin:100px auto; padding:20px;
            background:white; border-radius:8px;
            box-shadow:0 0 10px gray;
        }
        input { width:100%; padding:8px; margin:5px 0; }
        .btn { background:#4CAF50; color:white; border:none; }
        .err { color:red; text-align:center; }
    </style>
</head>
<body>

<div class="box">
    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="submit" value="Login" class="btn">
    </form>

    <div class="err">
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) out.print(error);
        %>
    </div>
</div>

</body>
</html>
