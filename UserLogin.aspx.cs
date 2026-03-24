using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class UserLogin : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["LearnFlowDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Initial load
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string mode = hidMode.Value;
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();
        string name = txtName.Text.Trim();

        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            ShowError("Please fill in all required fields.");
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                if (mode == "signup")
                {
                    // Check if exists
                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @email", conn);
                    checkCmd.Parameters.AddWithValue("@email", email);
                    int count = (int)checkCmd.ExecuteScalar();

                    if (count > 0)
                    {
                        ShowError("Email already exists. Please login.");
                        return;
                    }

                    // Insert
                    SqlCommand insertCmd = new SqlCommand("INSERT INTO Users (FullName, Email, Password) VALUES (@name, @email, @pass)", conn);
                    insertCmd.Parameters.AddWithValue("@name", name);
                    insertCmd.Parameters.AddWithValue("@email", email);
                    insertCmd.Parameters.AddWithValue("@pass", password);
                    insertCmd.ExecuteNonQuery();

                    SetSessionAndRedirect(email);
                }
                else
                {
                    // Login
                    SqlCommand loginCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @email AND Password = @pass", conn);
                    loginCmd.Parameters.AddWithValue("@email", email);
                    loginCmd.Parameters.AddWithValue("@pass", password);
                    int count = (int)loginCmd.ExecuteScalar();

                    if (count > 0)
                    {
                        SetSessionAndRedirect(email);
                    }
                    else
                    {
                        ShowError("Invalid email or password.");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            ShowError("Database Error: " + ex.Message);
        }
    }

    private void SetSessionAndRedirect(string email)
    {
        Session["UserEmail"] = email;
        System.Web.Security.FormsAuthentication.SetAuthCookie(email, false);
        Response.Redirect("Home.aspx");
    }

    private void ShowError(string msg)
    {
        lblError.Text = msg;
        alertBox.Visible = true;
    }
}