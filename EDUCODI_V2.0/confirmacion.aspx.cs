using EDUCODI_V2._0.Models;
using MimeKit;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Data.Entity.Core.Common.CommandTrees.ExpressionBuilder;
using System.Data.Entity.Validation;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EDUCODI_V2._0
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        public async Task<bool> CorreoExisteAsync(string token)
        {
            using (var contexto = new educodiDBEntities1())
            {
                return await contexto.Usuarios.AnyAsync(u => u.token_validacion == token);
            }
        }
        protected void btnConfirmar_Click(object sender, EventArgs e)
        {
           
        }
    }
}
    