<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import ="java.util.*"%>
<%@page import ="java.sql.*"%>
<%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream" %>
<%@ page import ="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
<%@ include file="connect.jsp" %>

<%!
public String generateHash(String input) {
    try {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] bytes = md.digest(input.getBytes("UTF-8"));

        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) {
            String hex = Integer.toHexString(0xff & b);
            if(hex.length() == 1) sb.append('0');
            sb.append(hex);
        }
        return sb.toString();
    } catch(Exception e) {
        return null;
    }
}
%>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>End User </title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<link href="style.css" rel="stylesheet" type="text/css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/arial.js"></script>
<script type="text/javascript" src="js/cuf_run.js"></script>
<style type="text/css">
.style28 {font-size: 16px; font-weight: bold;}
.style3 {font-size: 12px}
.style31 {font-size: 18px}
</style>
</head>

<body>
<div class="main">
<div class="menu_nav">
<div class="menu_nav_resize">
<ul>
<li class="active"><a href="EU_Login.jsp">End User </a></li>
<li><a href="EU_Login.jsp">Logout</a></li>
</ul>
</div>
<div class="clr"></div>
</div>

<div class="header">
<div class="header_resize">
<div class="logo">
<h1>Ensuring Secure Data Storage and Access Control in Cloud Computing</h1>
</div>
</div>
</div>

<div class="content">
<div class="content_resize">
<div class="mainbar">
<div class="article">
<h2><span>Request Secret Key</span></h2>

<%
try
{
    String owner = request.getParameter("t142");
    String fname = request.getParameter("t14");
    String uname=(String)application.getAttribute("uname");
    String generate ="Requested",sk="";

    SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
    SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
    Date now = new Date();

    String strDate = sdfDate.format(now);
    String strTime = sdfTime.format(now);
    String dt = strDate + "   " + strTime;

    String query1="select * from cloudserver where fname='"+fname+"' and downer='"+owner+"'";
    Statement st1=connection.createStatement();
    ResultSet rs1=st1.executeQuery(query1);

    if ( rs1.next())
    {

        // 🔗 TAMPER CHECK (ADDED ONLY)
        boolean isTampered = false;

        Statement stHash = connection.createStatement();
        ResultSet rsHash = stHash.executeQuery(
        "SELECT file_hash FROM ownerfiles WHERE fname='"+fname+"' ORDER BY dt DESC LIMIT 1"
        );

        if(rsHash.next()) {
            String originalHash = rsHash.getString("file_hash");
            String content = rs1.getString(3); // ct column

            String currentHash = generateHash(content);

            if(!originalHash.equals(currentHash)){
                isTampered = true;
            }
        }

        if(isTampered){
%>
<h2 class="style31" style="color:red;">Request Denied - File is Tampered</h2>
<p><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
            return;
        }
        // 🔗 END OF ADDITION

        String duplcheck=rs1.getString(10);

        if (duplcheck.equalsIgnoreCase("Verified")||duplcheck.equalsIgnoreCase("Shared"))
        {
            String query="select * from request where user='"+uname+"' and fname='"+fname+"' and owner='"+owner+"'";
            Statement st=connection.createStatement();
            ResultSet rs=st.executeQuery(query);

            if ( rs.next()==true)
            {
                sk=rs.getString(5);

                if(sk.equalsIgnoreCase("Requested"))
                {
%>
<h2 class="style31">Request Already Sent To Data Owner!</h2>
<p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
                }
                else if(sk.equalsIgnoreCase("No"))
                {
                    String query3="update request set secretkey='Requested' where user='"+uname+"' and owner='"+owner+"' and fname='"+fname+"'";
                    connection.createStatement().executeUpdate(query3);
%>
<h2 class="style31">Request Sent To Data Owner !</h2>
<p><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
                }
                else
                {
%>
<h2 class="style31">Request Already Sent To Data Owner !</h2>
<p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
                }
            }
            else
            {
                String query4="insert into request(user,owner,fname,secretkey,decryptkey) values('"+uname+"','"+owner+"','"+fname+"','Requested','No')";
                connection.createStatement().executeUpdate(query4);
%>
<h2 class="style31">Request Sent To Data Owner !</h2>
<p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
            }
        }
        else
        {
%>
<h2 class="style31">Please Wait For Cloud To Verify File ! </h2>
<p><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
        }

    }
    else
    {
%>
<h2 class="style31">File Doesn't Exist / File Is Not Verified By Cloud ! </h2>
<p><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
<%
    }

    connection.close();
}
catch(Exception e)
{
    out.println(e.getMessage());
}
%>

</div>
</div>

<div class="sidebar">
<div class="gadget">
<h2 class="star">Menu</h2>
<ul class="sb_menu">
<li><a href="EU_Main.jsp">Home</a></li>
<li><a href="EU_Login.jsp">Logout</a></li>
</ul>
</div>
</div>

<div class="clr"></div>
</div>
</div>

</div>
</body>
</html>