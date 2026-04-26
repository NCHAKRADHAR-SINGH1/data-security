<%@ page import="java.sql.*"%>
<%@ page import="java.util.*" %>
<%
	Connection connection = null;
 	try {
     

	  	Class.forName("com.mysql.jdbc.Driver");	
		connection = DriverManager.getConnection("jdbc:mysql://mysql.railway.internal:3306/railway","root","wghVadb0esAzoXQtkUucEyFZTAMCyxes");
      	String sql="";

	}
	catch(Exception e)
	{
		System.out.println(e);
	}
%>