<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>

<!DOCTYPE html>
<html>

<head>
    <base href="<%=basePath%>">
    <title>Title</title>
    <script type="text/javascript">
        function checkLogin(){
            var name = document.getElementById("name");
            var pwd = document.getElementById("pwd");
            if(name.value=="" || name.value.length<3){
                alert("账号不能小于3位");
                name.focus();
                return false;
            }
            if(pwd.value=="" || pwd.value.length<3){
                alert("密码不能小于3位");
                pwd.focus();
                return false;
            }
            return true;
        }

    </script>
</head>
<body>
<h1>登录</h1>

<div style="float: right;margin-right: 100px;margin-top: -30px"><a href ="Register.jsp">注册</a></div>

<hr>
用户登录
<form action="login" method="post" onsubmit="return checkLogin()">
    <div style="margin: 30px auto;width: 300px">
        <table>
            <tr>
                <td>账号:</td>
                <td><input type="text" name="name" id="name"></td>
            </tr>
            <tr>
                <td>密码:</td>
                <td><input type="password" name="password" id="password"></td>
            </tr>
            <tr>
                <td align="center" colspan="2">
                    <input type="submit" value="登录">
                    <input type="reset" value="重填">
                </td>

            </tr>
        </table>
    </div>
</form>
<%
    String msg;
    if(session.getAttribute("loginMsg")!=null) {
        msg = session.getAttribute("loginMsg") + "";
        session.removeAttribute("loginMsg");
%>
<script>alert("<%=msg%>")</script>
<%
    }
%>
</body>
</html>