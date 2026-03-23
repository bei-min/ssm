<%--
  Created by IntelliJ IDEA.
  User: bei_min-g
  Date: 2023/12/20
  Time: 8:27
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String path = request.getContextPath();
  String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
%>

<html>
<head>
  <base href="<%=basePath%>">
  <title>Title</title>
  <script type="text/javascript">
    function checkreg(){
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
<h1>注册</h1>

<div style="float: right;margin-right: 100px;margin-top: -30px"><a href ="index.jsp">登录</a></div>

<hr>
用户注册
<form action="insertUser" method="post" onsubmit="return checkreg()">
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
        <td>确认密码:</td>
        <td><input type="password" name="repwd" id="repwd"></td>
      </tr>
      <tr>
        <td align="center" colspan="2">
          <input type="submit" value="注册">
          <input type="reset" value="重填">
        </td>

      </tr>
    </table>
  </div>
</form>
<%
  String msg = "注册失败，昵称重复";
  if(session.getAttribute("AddBioMsg")!=null) {
    msg = session.getAttribute("AddBioMsg") + "";
    session.removeAttribute("AddBioMsg");
%>
<script>alert("<%=msg%>")</script>
<%
}
%>

</body>
</html>