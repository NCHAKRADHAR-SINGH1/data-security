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
<title>Data Owner </title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<link href="style.css" rel="stylesheet" type="text/css" />
</head>

<body>
<div class="main">
<div class="menu_nav">
<div class="menu_nav_resize">
<ul>
<li class="active"><a href="DO_Main.jsp">Data Owner </a></li>
<li><a href="DO_Login.jsp">Logout</a></li>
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
<h2><span>File Details </span></h2>

<%
String s2="",s3="",s4="",s5="",s6="",s7="",s8="",s9="",s10="";
int i=0;

int id = Integer.parseInt(request.getParameter("usid"));

try 
{
    String query="Select *from cloudserver where id='"+id+"'"; 
    Statement st=connection.createStatement();
    ResultSet rs=st.executeQuery(query);

    while ( rs.next() )
    {
        i=rs.getInt(1);
        s2=rs.getString(2);
        s3=rs.getString(3);
        s4=rs.getString(4);
        s5=rs.getString(5);
        s6=rs.getString(6);
        s7=rs.getString(7);
        s8=rs.getString(8);
        s9=rs.getString(9);
        s10=rs.getString(10);
    }

    // 🔗 BLOCKCHAIN VERIFICATION
    String fileHash = "";
    String previousHash = "";
    String currentHash = "";
    boolean isSafe = true;

    try {
        Statement stHash = connection.createStatement();
        ResultSet rsHash = stHash.executeQuery("SELECT file_hash, previous_hash, current_hash FROM ownerfiles WHERE fname='"+s2+"' ORDER BY dt DESC LIMIT 1");

        if(rsHash.next()) {
            fileHash = rsHash.getString("file_hash");
            previousHash = rsHash.getString("previous_hash");
            currentHash = rsHash.getString("current_hash");

           String currentContentHash = generateHash(s3);

if(!fileHash.equals(currentContentHash)) {
    isSafe = false;
}
        }
    } catch(Exception e) {
        isSafe = false;
    }

%>

<table width="549" border="1" style="border-collapse:collapse" cellpadding="0" cellspacing="0" align="center">
<tr>
<td bgcolor="#FF0000"><strong>ID :</strong></td>
<td><input readonly="readonly" type="text" value="<%=i%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>File Name :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s2%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Contents :</strong></td>
<td><textarea readonly rows="10" cols="50"><%=s3%></textarea></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Trapdoor :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s4%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Secret Key :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s5%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Rank :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s6%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Date & Time :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s7%>" size="49" /></td>
</tr>

<tr>
<td bgcolor="#FF0000"><strong>Data Owner :</strong></td>
<td><input readonly="readonly" type="text" value="<%=s8%>" size="49" /></td>
</tr>

<!-- 🔥 NEW ROW -->
<tr>
<td bgcolor="#FF0000"><strong>File Status :</strong></td>
<td>
<%
if(isSafe){
    out.println("<span style='color:green;font-weight:bold;'>File is Safe</span>");
}else{
    out.println("<span style='color:red;font-weight:bold;'>File is Tampered</span>");
}
%>
</td>
</tr>

</table>

<%
connection.close();
}
catch(Exception e)
{
    out.println(e.getMessage());
}
%>

<p align="right"><a href="DO_Main.jsp">Back</a></p>

</div>
</div>
</div>
</div>
</div>

</body>
</html>