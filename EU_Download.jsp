<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>End User </title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<link href="style.css" rel="stylesheet" type="text/css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/arial.js"></script>
<script type="text/javascript" src="js/cuf_run.js"></script>
<style type="text/css">
<!--
.style20 {font-size: 14px; color: #FFFF00; }
.style21 {
	color: #FF0000;
	font-weight: bold;
}
-->
</style>
</head>
<body>
<div class="main">
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
            <li class="active"><a href="EU_Login.jsp">End User </a></li>
			<li><a href="EU_Login.jsp">Logout</a></li>
        <li></li>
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
          <h2 class="style21">Download File </h2>
          <p>&nbsp;</p>
          <form action="EU_Download1.jsp" method="post" id="form1">
              <table width="509" style="border-collapse:collapse" cellpadding="0" cellspacing="0" height="241" border="0" align="center">
                <tr>
                  <td width="212" height="40" bgcolor="#FF0000"><span class="style20">Enter File Name : </span></td>
                  <td width="342"><label>
                    <input required="required" name="t1" type="text" size="40" />
                  </label></td>
                </tr>
                <tr>
                  <td height="40" bgcolor="#FF0000"><span class="style20">Trapdoor :</span></td>
                  <td><input name="t12" type="text" size="40" /></td>
                </tr>
                <tr>
                  <td height="40" bgcolor="#FF0000"><span class="style20">Decrypt Key :</span></td>
                  <td><input name="t13" type="text" size="40" /></td>
                </tr>
                <tr>
                  <td height="40" bgcolor="#FF0000"><span class="style20">Secret Key :</span></td>
                  <td><input name="t132" type="text" size="40" /></td>
                </tr>
                <tr>
                  <td><div align="right"></div></td>
                  <td><label>
                      <div align="left">
                        <input type="submit" name="Submit" value="Req Keys" />
                        <input type="submit" name="Submit2" value="Download" />
                      </div>
                    </label></td>
                </tr>
            </table>
          </form>
            <p align="right"><a href="EU_Main.jsp">Back</a></p>
          <div class="article"></div>
        </div>
      </div>
      <div class="sidebar">
        <div class="searchform">
          <form id="formsearch" name="formsearch" method="post" action="#">
            <input name="button_search" src="images/search_btn.gif" class="button_search" type="image" />
            <span>
            <input name="editbox_search" class="editbox_search" id="editbox_search" maxlength="80" value="Search" type="text" />
            </span>
          </form>
          <div class="clr"></div>
        </div>
        <div class="gadget">
          <h2 class="star">Menu</h2>
          <ul class="sb_menu">
			<li><a href="EU_Main.jsp">Home</a></li>
            <li><a href="EU_ViewFiles.jsp">View Files</a> </li>
            <li><a href="EU_Login.jsp">Logout</a></li>
          </ul>
        </div>
        <div class="gadget"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg">
    <div class="fbg_resize">
      <div class="clr"></div>
    </div>
  </div>
  <div class="footer">
    <div class="footer_resize">
      <p class="lf">&nbsp;</p>
      <div class="clr"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
