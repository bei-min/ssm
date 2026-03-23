<%--
  Created by IntelliJ IDEA.
  User: bei_min-g
  Date: 2024/2/20
  Time: 20:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>管理-发布活动</title>
    <style>
        /* 导航栏样式 */
        #navigation {
            background-color: #333;
            padding: 10px;
        }

        #navigation ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        #navigation ul li {
            display: inline-block;
            margin-right: 10px;
        }

        #navigation ul li a {
            text-decoration: none;
            padding: 10px;
            color: #fff;
            border-radius: 4px;
            transition: background-color 0.3s ease;
        }

        #navigation ul li a:hover {
            color: aquamarine;
            background-color: #555;
        }
    </style>
    <style>
        /* 外部容器 */
        .container {
            margin-left: 30%;
            margin-top: 30px;
        }

        /* 表单样式 */
        .upload-form {
            background-color: #fff;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 500px;
            height: auto;
        }
        .upload-form div{
            display: inline-block;
        }
        .upload-form h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
        }
        .form-group p {
            display: block;
            text-align: center;
            font-weight: bold;
        }

        .form-group input[type="file"] {
            width: 100%;
            padding: 10px;
        }

        .form-button{
            margin-left: 10%;
            margin-top: 30px;
        }

        .form-button input{
            width: 100px;
            padding: 10px;
            background-color: #337ab7;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .form-button input:hover {
            background-color: #23527c;
            color: orange;
        }

        body {
            background-image: url("资源/入库背景.png");
            background-size: 100%;
            background-position: center;
            background-repeat: no-repeat;
        }
        .form-group input[type="text"] {
            color: black;
            text-align: start;
            border-top: none;
            border-left: none;
            border-right: none;
            border-bottom: 2px solid rgb(42,42,42);
            margin-top: 10px;
            width: 495px;
            height: 25px;
            outline: none;
        }
        .form-group input:hover{
            background-color: rgb(241,242,243);
            border-bottom: 2px solid rgb(33,122,202)
        }
        #intro{
            height: 200px;
            border-top: 2px solid rgb(42,42,42);
            border-left: 2px solid rgb(42,42,42);
            border-right: 2px solid rgb(42,42,42);
        }
    </style>
</head>
<body>
<div id="navigation">
    <ul>
        <li><a href="管理.jsp">返回</a></li>
    </ul>
</div>
<form class="container" action="addActive" method="post">
    <div class="upload-form">
        <h2>发布活动</h2>
        <div style="width: 400px; float: left; margin-top: 30px;">
            <div class="form-group">
                <label>活动名称: </label>
                <input type="text" name="name" id="name">
            </div>
            <div class="form-group" style="margin-top: 20px; margin-bottom: 50px">
                <label style="text-align: center">活动简介(200字以内) </label>
                <input type="text" name="intro" id="intro" style="white-space: pre-wrap;">
            </div>
            <div class="form-group">
                <label>悬赏积分: </label>
                <input type="text" name="point" id="point" style="width:295px;">
            </div>
        </div>
        <div class="form-button">
            <input type="reset" value="重填">
            <input type="submit" value="提交" style="margin-left: 150px;">
        </div>
    </div>
</form>
<%
    String msg;
    if(session.getAttribute("AddActMsg")!=null) {
        msg = session.getAttribute("AddActMsg") + "";
        session.removeAttribute("AddActMsg");
%>
<script>alert("<%=msg%>")</script>
<%
    }
%>
</body>
</html>
