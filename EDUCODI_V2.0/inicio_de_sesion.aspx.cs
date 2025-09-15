using EDUCODI_V2._0.Models;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUCODI_V2._0
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnInicio_Click(object sender, EventArgs e)
        {
            if (IsReCaptchValid())
            {
         
                string correo = Request.Form["correo"];
                string password = Request.Form["password"];
             

                using (var context1 = new educodiDBEntities1())
                {

                    bool correoExiste = context1.Usuarios.Any(u => u.correo == correo);
                    if (correoExiste)
                    {
                        ScriptManager.RegisterClientScriptBlock(this, typeof(string),
                            "CorreoDuplicado", "alert('Este correo ya está registrado. Por favor usa otro.');", true);
                        return;
                    }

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
    }
}