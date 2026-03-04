using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ejemplo1
{
    public partial class ejemplo1 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSave1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
               
            }
        }

        protected void btnSave2_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
            }
        }

        protected void btnSaveRange_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
            }
        }

        protected void btnSave3_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
              
            }
        }

        protected void btnSave4_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
              
            }
        }

        protected void btnSave5_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                
            }
        }

        protected void cuvCategory_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (args.Value == "Clothing" ||
                args.Value == "Footwear" ||
                args.Value == "Accessories")
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}