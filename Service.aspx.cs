using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Service : System.Web.UI.Page
{
    int i;
    SqlConnection cn;
    SqlCommand cmd;
    SqlDataReader dr;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserEmail"] == null)
        {
            Response.Redirect("UserLogin.aspx");
        }

        // Use the connection string from Web.config for consistency
        cn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\sujen_project.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True");
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string Name = txtName.Text;
        string Email = txtEmail.Text;
        string Qualification = txtQualification.Text;
        string Address = txtAddress.Text;
        string Experience = txtExperience.Text;
        string VideoLink = txtVideoLink.Text;
        string Message = txtMessage.Text;

        // Use parameterized query to prevent SQL injection and handle special characters
        string query = "INSERT INTO Service (Name, Email, Qualification, Address, Experience, VideoLink, Message) VALUES (@Name, @Email, @Qualification, @Address, @Experience, @VideoLink, @Message)";

        cmd = new SqlCommand(query, cn);
        cmd.Parameters.AddWithValue("@Name", Name);
        cmd.Parameters.AddWithValue("@Email", Email);
        cmd.Parameters.AddWithValue("@Qualification", Qualification);
        cmd.Parameters.AddWithValue("@Address", Address);
        cmd.Parameters.AddWithValue("@Experience", Experience);
        cmd.Parameters.AddWithValue("@VideoLink", VideoLink);
        cmd.Parameters.AddWithValue("@Message", Message);

        cn.Open();
        i = cmd.ExecuteNonQuery();
        cn.Close();

        // Show successful alert using SweetAlert2 via JavaScript injection
        // Escape the Name variable for JavaScript to prevent errors with quotes
        string safeName = Name.Replace("'", "\\'"); 
        string script = "Swal.fire('Your Video will Submitted Successfully!', 'Thank you " + safeName + ", we will get back to you soon, if your video is correct!.', 'success');";
        ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
    }
}