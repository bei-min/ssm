<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %><%--
  Created by IntelliJ IDEA.
  User: bei_min-g
  Date: 2024/2/20
  Time: 20:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>管理</title>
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
        body {
            background-image: url("资源/入库背景.png");
            background-size: 100%;
            background-position: center;
            background-repeat: no-repeat;
        }
        .container{
            display: grid;
            margin-left: 30%;
            background-color: rgba(247 , 248 , 249);
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            padding: 10px;
            width: 600px;
            margin-right: 5%;
            margin-top: 50px;
            text-align: center;
        }
        .aa{
            margin-left: 40%;
            text-decoration: none;
            transition: background-color 0.3s ease;
            width: 100px;
            padding: 10px;
            background-color: #337ab7;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            float: right;
            display: block;
            margin-top: 50px;
        }
        .aa:hover{
            background-color: #23527c;
            color: orange;
        }
    </style>
</head>
<body>
    <div id="navigation">
        <ul>
            <li><a href="./main.jsp">商城</a></li>
            <li style="color: rgb(21,143,197); margin-right: 10px;"><b>管理</b></li>
            <li><a href="./活动.jsp">活动</a></li>
        </ul>
    </div>

    <div class="container">
        <a class="aa" href="管理-发布活动.jsp">发布活动</a>
        <a class="aa" href="管理-终止活动.jsp">终止活动</a>
        <a class="aa" href="仓库-入库.jsp">添加商品</a>
    </div>
</body>
</html>
