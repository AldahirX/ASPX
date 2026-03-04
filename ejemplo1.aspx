<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ejemplo1.aspx.cs" Inherits="ejemplo1.ejemplo1" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title></title>
</head>
<body>
<form id="form1" runat="server">
<div>


<asp:Label runat="server" Font-Bold="true" Text="Price" /><br /> 
<asp:TextBox runat="server" ID="txtPrice" />
<asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrice" Display="Dynamic" ForeColor="Red" SetFocusOnError="true"
ErrorMessage="* Price is a required field. Please enter a price." ValidationGroup="Group1" /><br />
<asp:Button runat="server" ID="btnSave1" OnClick="btnSave1_Click" Text="Save" ValidationGroup="Group1" /><br /><br />


<asp:Label runat="server" Font-Bold="true" Text="Reorder Level" /><br /> 
<asp:TextBox runat="server" ID="txtReorderLevel" />
<asp:CompareValidator runat="server" ControlToValidate="txtReorderLevel" Display="Dynamic" ForeColor="Red" Operator="GreaterThanEqual"
SetFocusOnError="true" ErrorMessage="* Reorder level must be greater than or equal to 0. Please enter a valid reorder level." Type="Integer" ValueToCompare="0" ValidationGroup="Group2" /><br />
<asp:Button runat="server" ID="btnSave2" OnClick="btnSave2_Click" Text="Save" ValidationGroup="Group2" />
    <br /><br />


<asp:Label runat="server" Font-Bold="true" Text="Reorder Level (0-10)" /><br />
<asp:TextBox runat="server" ID="txtReorderLevelRange" />

<asp:RangeValidator 
    runat="server"
    ControlToValidate="txtReorderLevelRange"
    MinimumValue="0"
    MaximumValue="10"
    Type="Integer"
    Display="Dynamic"
    ForeColor="Red"
    SetFocusOnError="true"
    ErrorMessage="Reorder level is invalid. Please enter a value between 0 and 10."
    ValidationGroup="Group2B" />

<br />

<asp:Button 
    runat="server"
    ID="btnSaveRange"
    OnClick="btnSaveRange_Click"
    Text="Save"
    ValidationGroup="Group2B" />

<br /><br />

<asp:Label runat="server" Font-Bold="true" Text="Customer" /><br />
<asp:Table runat="server">

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Zip Code" />
</asp:TableCell>
<asp:TableCell>
<asp:TextBox runat="server" ID="txtZipCode" />
<asp:RegularExpressionValidator runat="server"
    ControlToValidate="txtZipCode"
    Display="Dynamic"
    ForeColor="Red"
    SetFocusOnError="true"
    ErrorMessage="* Zip code must be 5 digits."
    ValidationExpression="\d{5}"
    ValidationGroup="Group3" />
</asp:TableCell>
</asp:TableRow>

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Phone" />
</asp:TableCell>
<asp:TableCell>
<asp:TextBox runat="server" ID="txtPhone" />
<asp:RegularExpressionValidator runat="server"
    ControlToValidate="txtPhone"
    Display="Dynamic"
    ForeColor="Red"
    SetFocusOnError="true"
    ErrorMessage="* Phone format: 123-456-7890"
    ValidationExpression="\d{3}-\d{3}-\d{4}"
    ValidationGroup="Group3" />
</asp:TableCell>
</asp:TableRow>

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Email Address" />
</asp:TableCell>
<asp:TableCell>
<asp:TextBox runat="server" ID="txtEmailAddress" />
<asp:RegularExpressionValidator runat="server"
    ControlToValidate="txtEmailAddress"
    Display="Dynamic"
    ForeColor="Red"
    SetFocusOnError="true"
    ErrorMessage="* Email format: xxx@yyy.zzz"
    ValidationExpression="\S+@\S+\.\S+"
    ValidationGroup="Group3" />
</asp:TableCell>
</asp:TableRow>

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Password" />
</asp:TableCell>
<asp:TableCell>
<asp:TextBox runat="server" ID="txtPassword" TextMode="Password" />
<asp:RegularExpressionValidator runat="server"
    ControlToValidate="txtPassword"
    Display="Dynamic"
    ForeColor="Red"
    SetFocusOnError="true"
    ErrorMessage="* Password must be between 5 and 10 characters."
    ValidationExpression="^\S{5,10}$"
    ValidationGroup="Group3" />
</asp:TableCell>
</asp:TableRow>

</asp:Table>

<asp:Button runat="server"
    ID="btnSave3"
    Text="Save"
    OnClick="btnSave3_Click"
    ValidationGroup="Group3" />

    <br /> <br />


<asp:Label runat="server" Font-Bold="true" Text="Category" /><br /> 
<asp:TextBox runat="server" ID="txtCategory" />

<asp:CustomValidator 
    runat="server"
    ID="cuvCategory"
    ControlToValidate="txtCategory"
    Display="Dynamic"
    ForeColor="Red"
    OnServerValidate="cuvCategory_ServerValidate"
    SetFocusOnError="true"
    ErrorMessage="Category is invalid. Please enter Clothing, Footwear, or Accessories."
    ValidationGroup="Group4" />

<br />

<asp:Button 
    runat="server"
    ID="btnSave4"
    OnClick="btnSave4_Click"
    Text="Save"
    ValidationGroup="Group4" />

    <br /> <br />

    <asp:Label runat="server" Font-Bold="true" Text="Customer" /><br />

<asp:Table runat="server">

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Zip Code" />
</asp:TableCell>
<asp:TableCell>

<asp:TextBox runat="server" ID="TextBox1" />

<asp:RequiredFieldValidator 
    runat="server"
    ControlToValidate="txtZipCode"
    Display="Dynamic"
    ErrorMessage="Zip code is a required field. Please enter a zip code."
    ForeColor="Red"
    SetFocusOnError="true"
    Text="*" />

<asp:RegularExpressionValidator 
    runat="server"
    ControlToValidate="txtZipCode"
    Display="Dynamic"
    ErrorMessage="Zip code is invalid. Please enter a zip code of the form: #####."
    ForeColor="Red"
    SetFocusOnError="true"
    Text="*"
    ValidationExpression="\d{5}" />

</asp:TableCell>
</asp:TableRow>

<asp:TableRow>
<asp:TableCell>
<asp:Label runat="server" Text="Phone" />
</asp:TableCell>
<asp:TableCell>

<asp:TextBox runat="server" ID="TextBox2" />

<asp:RequiredFieldValidator
    runat="server"
    ControlToValidate="txtPhone"
    Display="Dynamic"
    ErrorMessage="Phone number is a required field. Please enter a phone number."
    ForeColor="Red"
    SetFocusOnError="true"
    Text="*" />

<asp:RegularExpressionValidator 
    runat="server"
    ControlToValidate="txtPhone"
    Display="Dynamic"
    ErrorMessage="Phone number is invalid. Please enter a phone number of the form: ###-###-####."
    ForeColor="Red"
    SetFocusOnError="true"
    Text="*"
    ValidationExpression="\d{3}-\d{3}-\d{4}" />

</asp:TableCell>
</asp:TableRow>

</asp:Table>

<asp:Button 
    runat="server"
    ID="btnSave5"
    OnClick="btnSave5_Click"
    Text="Save" />

<br /><br />

<asp:ValidationSummary 
    runat="server"
    DisplayMode="BulletList"
    ForeColor="Red"
    HeaderText="The following errors have occurred on this page. Please correct them."
    ShowMessageBox="false"
    ShowSummary="true" />

</div>
</form>
</body>
</html>