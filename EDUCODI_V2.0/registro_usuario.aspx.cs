using EDUCODI_V2._0.Models;
using MimeKit;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.Entity;
using System.Data.Entity.Validation;
using System.IO;
using System.Linq;
using System.Net;
using System.Runtime.Remoting.Contexts;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MailKit.Net.Smtp;
using MailKit;
using MimeKit;


namespace EDUCODI_V2._0
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        //Hasheo contraseña
         public static string HashPassword(string password)
       {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(password);
                byte[] hash = sha256.ComputeHash(bytes);

                StringBuilder builder = new StringBuilder();
                foreach (byte b in hash)
                {
                    builder.Append(b.ToString("x2")); // Hexadecimal
                }
                return builder.ToString();
            }
        }
        //Hasheo contraseña

        //Comprobación correo
        public async Task<bool> CorreoExisteAsync(string correo)
        {
            using (var contexto = new educodiDBEntities1())
            {
                return await contexto.Usuarios.AnyAsync(u => u.correo == correo);
            }
        }

        // ✉️ Envío de correo con validación
        public void EnviarCorreoValidacion(string destinatario, string asunto, string cuerpoHtml)
        {
            string servidor = "smtp.hostinger.com";
            int puerto = 587;

            string gmailUser = "contacto@educodi.com.mx"; 
            string gmailPass = "Educodi5384$$";

            var mensaje = new MimeMessage();
            mensaje.From.Add(new MailboxAddress("EDUCODI", gmailUser));
            mensaje.To.Add(new MailboxAddress("", destinatario));
            mensaje.Subject = asunto;

            var cuerpo = new BodyBuilder()
            {
                HtmlBody = cuerpoHtml,
                TextBody = "Este correo contiene un enlace para validar tu cuenta en EDUCODI."
            };

            mensaje.Body = cuerpo.ToMessageBody();

            try
            {
                using (var cliente = new SmtpClient())
                {
                    cliente.CheckCertificateRevocation = true;
                    cliente.Connect(servidor, puerto, MailKit.Security.SecureSocketOptions.StartTls);
                    cliente.Authenticate(gmailUser, gmailPass);
                    cliente.Send(mensaje);
                    cliente.Disconnect(true);
                }
            }
            catch (Exception ex)
            {

                HttpContext.Current.Response.Write($"<p>Error al enviar correo: {ex.Message}</p>");
            }
        }

        // Registro de usuario con validación
        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            if (IsReCaptchValid())
            {
                string nombre = Request.Form["nombre"];
                string correo = Request.Form["correo"];
                string password = Request.Form["password"];
                string fechaNacimiento = Request.Form["fechaNacimiento"];
                string rol = "alumno";

                using (var context1 = new educodiDBEntities1())
                {

                    bool correoExiste = context1.Usuarios.Any(u => u.correo == correo);
                    if (correoExiste)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, typeof(string),
                            "CorreoDuplicado", "alert('Este correo ya está registrado. Por favor usa otro.');", true);
                        return;
                    }
                    
              
                    string passwordHash = HashPassword(password);
                    string token = Guid.NewGuid().ToString(); 

                    try
                    {
                        using (var context = new educodiDBEntities1())
                        {
                            Usuarios nuevoUsuario = new Usuarios()
                            {
                                nombre_usuario = nombre,
                                correo = correo,
                                contraseña = passwordHash,
                                rol = rol,
                                fecha_creacion = DateTime.Now,
                                FechaNacimiento = DateTime.Parse(fechaNacimiento),
                                status = "inactivo",
                                token_validacion = token
                            };

                            context.Usuarios.Add(nuevoUsuario);
                            context.SaveChanges();

                   
                            string urlValidacion = $"https://localhost:44379/confirmacion.aspx?token={token}";

                            // ✉️ Cuerpo del correo
                            BodyBuilder CuerpoMensaje = new BodyBuilder();
                            CuerpoMensaje.HtmlBody = $@"
                        <h2>¡Gracias por registrarte en EDUCODI!</h2>
                        <p>Haz clic en el siguiente enlace para validar tu correo:</p>
                        <a href='{urlValidacion}' style='color:#4CAF50;font-weight:bold;'>Validar mi correo</a>
                        <p>Si no te registraste, ignora este mensaje.</p>
                            ";

                          
                            EnviarCorreoValidacion(correo, "Validación de cuenta EDUCODI", CuerpoMensaje.HtmlBody);
                            Response.Redirect("correo_confirmacion.aspx");

                        }
                    }
                    catch (DbEntityValidationException ex)
                    {
                        foreach (var validationErrors in ex.EntityValidationErrors)
                        {
                            foreach (var validationError in validationErrors.ValidationErrors)
                            {
                                Response.Write($"<p>Error en propiedad <strong>{validationError.PropertyName}</strong>: {validationError.ErrorMessage}</p>");
                            }
                        }
                    }
                }
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this, typeof(string),
                    "MsgAlert", "window.location ='registro_usuario.aspx';alert('Olvidaste validar el Captcha')", true);
            }
        }

        //Validación reCaptcha
        public bool IsReCaptchValid()
        {
            var result = false;
            var captchaResponse = Request.Form["g-recaptcha-response"];
            var secretKey = ConfigurationManager.AppSettings["SecretKey"];
            var apiUrl = "https://www.google.com/recaptcha/api/siteverify?secret={0}&response={1}";
            var requestUri = string.Format(apiUrl, secretKey, captchaResponse);
            var request = (HttpWebRequest)WebRequest.Create(requestUri);

            using (WebResponse response = request.GetResponse())
            {
                using (StreamReader stream = new StreamReader(response.GetResponseStream()))
                {
                    JObject jResponse = JObject.Parse(stream.ReadToEnd());
                    var isSuccess = jResponse.Value<bool>("success");
                    result = (isSuccess) ? true : false;
                }
            }
            return result;
        }
        //Validación reCaptcha
    }
}