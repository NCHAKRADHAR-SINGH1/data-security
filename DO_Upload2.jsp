<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import ="java.util.*"%>
<%@ include file="connect.jsp" %>
<%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream" %>
<%@ page import ="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>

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

<%
try 
{
    long stime=System.currentTimeMillis();

    String file=request.getParameter("t422");
    String keys=request.getParameter("tt23");
    String cont=request.getParameter("text2");
    String mac =request.getParameter("t4");
    String status =request.getParameter("status");

    String dname=(String)application.getAttribute("doname");

    SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
    SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
    Date now = new Date();

    String strDate = sdfDate.format(now);
    String strTime = sdfTime.format(now);
    String dt = strDate + "   " + strTime;

    byte[] keyValue = keys.getBytes();
    Key key = new SecretKeySpec(keyValue, "AES");
    Cipher c = Cipher.getInstance("AES");
    c.init(Cipher.ENCRYPT_MODE, key);

    String dt1 = new String(Base64.encode(dt.getBytes()));

    KeyPairGenerator kg = KeyPairGenerator.getInstance("RSA");
    KeyPair kp = kg.generateKeyPair();
    Key pubKey = kp.getPublic();
    byte[] pub = pubKey.getEncoded();
    String pk = String.valueOf(pub); 

    String rank="0";

    Statement st=connection.createStatement();

    String task="Upload";
    st.executeUpdate("insert into transaction(user,fname,task,dt) values('"+dname+"','"+file+"','"+task+"','"+dt+"')");

    st.executeUpdate("insert into encryptkey(downer,fname,enkey,dt) values ('"+dname+"','"+file+"','"+keys+"','"+dt+"')");

    st.executeUpdate("insert into cloudserver(fname,ct,trapdoor,sk,rank,dt,downer,enckey,dupli_check) values ('"+file+"','"+cont+"','"+mac+"','"+pk+"','"+rank+"','"+dt1+"','"+dname+"','"+keys+"','"+status+"')");

    // 🔗 Blockchain
    String fileHash = generateHash(cont);

    String previousHash = "0";
    ResultSet rsHash = st.executeQuery("SELECT current_hash FROM ownerfiles ORDER BY dt DESC LIMIT 1");

    if(rsHash.next()) {
        previousHash = rsHash.getString("current_hash");
    }

    String currentHash = generateHash(fileHash + previousHash);

    st.executeUpdate("insert into ownerfiles(fname,ct,trapdoor,sk,rank,dt,downer,enckey,file_hash,previous_hash,current_hash) values ('"+file+"','"+cont+"','"+mac+"','"+pk+"','"+rank+"','"+dt1+"','"+dname+"','"+keys+"','"+fileHash+"','"+previousHash+"','"+currentHash+"')");

    long etime=System.currentTimeMillis();
    long ttime = etime-stime;
    long tpt=((cont.length())/ttime)*1024;

    Statement st1=connection.createStatement();
    st1.executeUpdate("insert into results values ('"+file+"','"+ttime+"','"+tpt+"')");
%>

<h3>File Uploaded Successfully!</h3>
<a href="DO_Main.jsp">Back</a>

<%
connection.close();
}
catch(Exception e)
{
    out.println(e.getMessage());
}
%>

</div>
</body>
</html>