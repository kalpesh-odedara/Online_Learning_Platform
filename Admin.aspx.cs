using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin : System.Web.UI.Page
{
    // Connection string to your database file
    string strcon = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\sujen_project.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["AdminUser"] == null)
            {
                pnlLogin.Visible = true;
                pnlDashboard.Visible = false;
            }
            else
            {
                pnlLogin.Visible = false;
                pnlDashboard.Visible = true;
            }
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // Hardcoded credentials: sujen / 123
        if (txtUser.Text == "sujen" && txtPass.Text == "123")
        {
            Session["AdminUser"] = "sujen";
            pnlLogin.Visible = false;
            pnlDashboard.Visible = true;
            lblError.Text = "";
        }
        else
        {
            lblError.Text = "Invalid Username or Password";
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Abandon();
        Response.Redirect("Home.aspx");
    }

    protected void btnViewContact_Click(object sender, EventArgs e)
    {
        pnlServiceData.Visible = false;
        pnlLoginData.Visible = false;
        FetchData("SELECT name, title, message FROM Contact", gvContact, pnlContactData);
    }

    protected void btnViewService_Click(object sender, EventArgs e)
    {
        pnlContactData.Visible = false;
        pnlLoginData.Visible = false;
        FetchData("SELECT * FROM Service", gvService, pnlServiceData);
    }

    protected void btnViewLogin_Click(object sender, EventArgs e)
    {
        pnlContactData.Visible = false;
        pnlServiceData.Visible = false;
        FetchData("SELECT FullName, Email, CreatedAt FROM Users", gvLogin, pnlLoginData);
    }

    // This section covers your Line 67 and onwards
    protected void btnUploadOffer_Click(object sender, EventArgs e)
    {
         
        try
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                // SQL Command for 3 columns: Title, Description, and VideoLink
                string query = "INSERT INTO Offer (Title, Description, VideoLink) VALUES (@title, @desc, @video)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    // Mapping the textboxes to the database parameters
                    cmd.Parameters.AddWithValue("@title", txtOfferTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@desc", txtOfferDetails.Text.Trim());
                    cmd.Parameters.AddWithValue("@video", txtVideoLink.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();

                    // Clear fields and notify user
                    txtOfferTitle.Text = "";
                    txtOfferDetails.Text = "";
                    txtVideoLink.Text = "";
                    Response.Write("<script>alert('Offer and Video successfully published!');</script>");
                }
            }
        }
        catch (Exception ex)
        {
            // Error handling if the database connection fails
            Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }

    private void FetchData(string query, GridView gv, Panel pnl)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(strcon))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        gv.DataSource = dt;
                        gv.DataBind();
                        pnl.Visible = true;
                    }
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }
}