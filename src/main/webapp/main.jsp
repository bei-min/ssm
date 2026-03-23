<%@ page import="com.example.utils.DBC" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.util.Objects" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>商城</title>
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
        .container div{
            display: inline-block;
            /*display: flex;*/
            /*justify-content: center;*/
            /*align-items: center;*/
            /*height: 85vh;*/
            /*position: absolute;*/
        }

        /* 表单样式 */
        .upload-form {
            float: left;
            background-color: rgba(247 , 248 , 249 , 0.8);
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            padding: 10px;
            width: 928px;
            margin-left: 50px;
            margin-top: 30px;
        }
        .upload-form div {
            background-color: rgb(255 , 255 , 255);
            display: inline-block;
            width: 200px;
            margin: 11px;
            padding: 5px;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .upload-form div button{
            width: 100px;
            padding: 10px;
            background-color: #337ab7;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .upload-form div button:hover {
            background-color: #23527c;
            color: orange;
        }

        .upload-right{
            float: right;
            background-color: rgba(247 , 248 , 249 , 0.8);
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            padding: 10px;
            width: 300px;
            height: 678px;
            margin-right: 50px;
            margin-top: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            text-align: center;
            width: 300px;
            margin-top: 30px;
        }
        .form-group p {
            display: block;
            text-align: center;
            font-weight: bold;
        }

        .upload-right button{
            width: 100px;
            padding: 10px;
            background-color: #337ab7;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 33.3%
        }

        .upload-right button:hover {
            background-color: #23527c;
            color: orange;
        }

        body {
            background-size: 100%;
            background-position: center;
            background-repeat: no-repeat;
        }

        .form-group div{
            display: inline-block;
            text-align: center;
        }
        .form-group div label{
            display: block;
            font-weight: bold;
            text-align: center;
            width: 300px;
            margin-top: 20px;
        }
        #name{
            background-color: rgba(247 , 248 , 249 , 0);
            color: black;
            text-align: center;
            border-top: none;
            border-left: none;
            border-right: none;
            border-bottom: 2px solid rgb(42,42,42);
            margin-top: 20px;
            width: 200px;
            height: 25px;
            outline: none;
            cursor: default;
        }
        #useID{
            background-color: rgba(247 , 248 , 249 , 0);
            color: black;
            text-align: center;
            border-top: none;
            border-left: none;
            border-right: none;
            border-bottom: 2px solid rgb(42,42,42);
            margin-top: 20px;
            width: 200px;
            height: 25px;
            outline: none;
            cursor: default;
        }
        #cnt{
            background-color: white;
            color: black;
            text-align: center;
            border-top: none;
            border-left: none;
            border-right: none;
            border-bottom: 2px solid rgb(42,42,42);
            margin-top: 20px;
            width: 200px;
            height: 25px;
            outline: none;
        }
        #cnt:hover{
            background-color: rgb(241,242,243);
            border-bottom: 2px solid rgb(33,122,202)
        }
        .submit{
            width: 100px;
            padding: 10px;
            background-color: #337ab7;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 100%;
            margin-top: 30px;
        }
        .submit:hover{
            background-color: #23527c;
            color: orange;
        }
    </style>
</head>
<body>
<div id="navigation">
    <ul>
        <li style="color: rgb(21,143,197); margin-right: 10px;"><b>商城</b></li>
        <li><a href="./管理.jsp">管理</a></li>
        <li><a href="./活动.jsp">活动</a></li>
    </ul>
</div>
<%
    String useName , usePoint;
    useName = "" + session.getAttribute("useName");
    usePoint = "" + session.getAttribute("usePoint");
%>
<div class="container">
    <div class="upload-form" id="upload-form"></div>

    <div class="upload-right">
        <form action="Buy" method="post" class="form-group" id="form-group">
            <label>欢迎使用本系统</label>
            <div>
                <label>当前账号</label>
                <input type="text" name="useName" id="useName" value="<%=useName%>" readonly="readonly">
            </div>
            <label id="usePoint"><%=usePoint%></label>
            <label>--------------------------------------</label>
            <div>
                <label>即将要兑换的物品</label>
                <input type="text" name="name" id="name" readonly="readonly">
            </div>
            <div>
                <label>兑换的数量</label>
                <input type="number" name="cnt" id="cnt" placeholder="请输入">
            </div>
            <div>
                <input type="submit" value="提交" class="submit">
            </div>
        </form>
        <button onclick="exit()">切换账号</button>
    </div>
</div>
<%--------------------------------用户----------------------------------%>

<script>
    sessionStorage.setItem("useName" , "<%=useName%>");
    sessionStorage.setItem("usePoint" , "<%=usePoint%>");
</script>

<script>
    exit = () =>{
        window.location.href="index.jsp";
    }
</script>
<%--------------------------------商品----------------------------------%>
<%
    class pair{
        final String name;
        final int cnt;
        final int point;
        final String img;
        public pair(String name, int cnt, int point, String img) {
            this.name = name;
            this.cnt = cnt;
            this.point = point;
            this.img = img;
        }
    }
    try{
        DBC dbc = new DBC();
        Statement statement = dbc.getStatement();
        String str = "select * from stock_sum";
        ResultSet flag = statement.executeQuery(str);
%>
<script>
    let main , box , img , name , point , cnt , button;
    let querPoint = Number(sessionStorage.getItem("usePoint"));
</script>
<%
    while(flag.next())
    {
        pair p = new pair(flag.getString("name"),
                flag.getInt("number"),
                flag.getInt("level"),
                flag.getString("img"));
        if(p.cnt > 0){
%>
<script>
    main = document.getElementById("upload-form");
    box = document.createElement("div");
    img = document.createElement("img");
    img.src = "<%=p.img%>";
    img.style.width = "190px";
    name = document.createElement("p");
    name.innerHTML = "<%=p.name%>";
    point = document.createElement("p");
    point.innerHTML = "花费积分:" + "<%=p.point%>";
    cnt = document.createElement("p");
    cnt.innerHTML = "库存数量:" + "<%=p.cnt%>";
    button = document.createElement("button");
    button.innerHTML = "兑换";
    button.id = "<%=p.name%>"
    button.addEventListener('click', function(e) {
        let Pname = document.getElementById("name");
        Pname.value = e.srcElement.id;
    });
    if(querPoint < <%=p.point%>){
        button.disabled=true;
        button.style.backgroundColor= "#555";
    }
    box.appendChild(img); box.appendChild(name);
    box.appendChild(point); box.appendChild(cnt);
    box.appendChild(button);
    main.appendChild(box);
</script>
<%
            }
        }
    }catch (Exception e){
        System.out.println("index错误！");
    }
    //System.out.println(nums);
%>

<%
    String msg;
    if(session.getAttribute("homeMsg")!=null) {
        msg = session.getAttribute("homeMsg") + "";
        session.removeAttribute("homeMsg");
%>
<script>alert("<%=msg%>")</script>
<%
    }
%>

<%
    msg = "";
    if(session.getAttribute("buyMsg")!=null) {
        msg = session.getAttribute("buyMsg") + "";
        session.removeAttribute("buyMsg");
%>
<script>alert("<%=msg%>")</script>
<%
    }
%>
</body>
</html>