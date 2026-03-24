using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Offer : System.Web.UI.Page
{
    // Connection string
    string strcon = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\sujen_project.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserEmail"] == null)
        {
            Response.Redirect("UserLogin.aspx");
        }
        
        if (!IsPostBack)
        {
            FetchOffers();
        }
    }

    private void FetchOffers()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                // Selecting Title, Description, and VideoLink from Offer table
                string query = "SELECT Title, Description, VideoLink FROM Offer";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        // Bind database results to the Repeater control
                        rptOffers.DataSource = dt;
                        rptOffers.DataBind();
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Error handling - replacing single quotes to avoid JS errors in alert
            string errorMsg = ex.Message.Replace("'", "");
            Response.Write("<script>alert('Database Error: " + errorMsg + "');</script>");
        }
    }
}