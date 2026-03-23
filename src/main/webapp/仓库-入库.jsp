<%@ page import="com.example.utils.DBC" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %><%--
  Created by IntelliJ IDEA.
  User: bei_min-g
  Date: 2024/2/20
  Time: 20:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>入库</title>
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
            float: right;
        }

        /* 表单样式 */
        .upload-form {
            background-color: #fff;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 800px;
            height: 500px;
            margin-top: 90px;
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
            background-image: url("./资源/入库背景.png");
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
            width: 295px;
            height: 25px;
            outline: none;
        }
        .form-group input:hover{
            background-color: rgb(241,242,243);
            border-bottom: 2px solid rgb(33,122,202)
        }
    </style>
    <style>
        table,
        th,
        td {
            border: 1px solid;
        }

        table {
            width: 100%;
            max-width: 400px;
            height: 420px;
            margin: 0 auto;
            display: block;
            overflow-x: auto;
            border-spacing: 0;
        }

        tbody {
            white-space: nowrap;
        }

        th,
        td {
            padding: 5px 10px;
            border-top-width: 0;
            border-left-width: 0;
        }

        th {
            position: sticky;
            top: 0;
            background: #fff;
            vertical-align: bottom;
        }

        th:last-child,
        td:last-child {
            border-right-width: 0;
        }

        tr:last-child td {
            border-bottom-width: 0;
        }

    </style>
    <script>
        const input = document.querySelector('input[type="file"]');
        const reader = new FileReader();

        function imger(input) {
            var file = input.files[0];
            if(window.FileReader) {
                var fi = new FileReader();
                fi.readAsDataURL(file);
                fi.onloadend = function(){
                    var img = document.getElementById("img");
                    img.src = fi.result;
                    var Mimg = document.getElementById("Mimg");
                    Mimg.value = fi.result;
                }
            }
        }
    </script>
</head>
<body>
    <div id="navigation">
        <ul>
            <li><a href="管理.jsp">返回</a></li>
        </ul>
    </div>
    <form class="container" action="instock" method="post" style="margin-right: 70px;">
        <div class="upload-form">
            <h2>入库</h2>
            <div style="width: 400px; float: left;margin-top: 30px;">
                <div class="form-group">
                    <label>商品名称: </label>
                    <input type="text" name="name" id="name">
                </div>
                <div class="form-group">
                    <label>商品数量: </label>
                    <input type="text" name="number" id="number">
                </div>
                <div class="form-group">
                    <label>积分单价: </label>
                    <input type="text" name="point" id="point">
                </div>
            </div>
            <div style="width: 400px; float: right; ">
                <div class="form-group">
                    <p>商品实物图</p>
                    <input type="file" onchange="imger(this)" name="img" style="text-align: center">
                    <img id='img' style="height: 200px;">
                    <input type="hidden" name="Mimg" id="Mimg" readonly="readonly">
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
        if(session.getAttribute("instockMsg")!=null) {
            msg = session.getAttribute("instockMsg") + "";
            session.removeAttribute("instockMsg");
    %>
    <script>alert("<%=msg%>")</script>
    <%
        }
    %>
</body>
</html>
