<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registro_usuario.aspx.cs" Inherits="EDUCODI_V2._0.WebForm3" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>EDUCODI</title>
    <link href="Resources/Styles.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Schoolbell&display=swap" rel="stylesheet">
         <script src="https://www.google.com/recaptcha/api.js" async defer></script>
</head>
<body>
    <form id="form1" runat="server">
    <!-- Encabezado -->
    <header class="header">
        <h1 class="schoolbell-regularBlue">E<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">U<span class="schoolbell-regularBlue">C<span class="schoolbell-regularYellow">O<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">I
        </h1>
        <div class="botones">

            <a href="pagina_inicio.aspx" class="agris">Página de inicio</a>
        </div>
    </header>
    <!-- Encabezado -->

    <!-- Cuerpo -->
        <main>
            <div class="inicio-contenedormrgb">
                <div class="inicio-text1">
                    <a href="index.aspx" class="botonflecha" style="display: inline-block;">
                        <img src="Resources/imag_inicio/flecha_izquierda5.svg" alt="Flecha izquierda" style="cursor: pointer;">
                    </a>
                    <h1>Registro de usuario</h1>
                     <form action="?" method="POST">
                     <input name="nombre" placeholder="Nombre(s)" class="inputb" required/>
                    <input name="correo" type="email" placeholder="Correo" class="inputb" required/>
  <style>
  .input-container {
    position: relative;
    display: inline-block;
  }

  .tooltip {
    position: absolute;
    top: 100%;
    left: 0;
    width: 250px;
    background: #f9f9f9;
    border: 1px solid #ccc;
    padding: 10px;
    font-size: 14px;
    border-radius: 6px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    display: none;
    z-index: 10;
    animation: fadeIn 0.3s ease-in-out;
  }

  .tooltip ul {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .tooltip li {
    margin-bottom: 5px;
    color: red;
    transition: color 0.3s ease;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(-5px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>

                         <div class="input-container">
                             <input id="password" class="inputb" name="password" type="password" placeholder="Contraseña"
                                 pattern="(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}"
                                 required />
                             <div class="tooltip" id="tooltip">
                                 <ul>
                                     <li id="longitud">🔒 Mínimo 8 caracteres</li>
                                     <li id="mayus">🔠 Una letra mayúscula</li>
                                     <li id="minus">🔡 Una letra minúscula</li>
                                     <li id="numero">🔢 Un número</li>
                                     <li id="simbolo">💥 Un símbolo (@$!%*?&)</li>
                                 </ul>
                             </div>
                         </div>

                         <script>
    const passwordInput = document.getElementById("password");
    const tooltip = document.getElementById("tooltip");

    passwordInput.addEventListener("focus", () => {
        tooltip.style.display = "block";
    });

    passwordInput.addEventListener("blur", () => {
        tooltip.style.display = "none";
    });

    passwordInput.addEventListener("input", () => {
        const val = passwordInput.value;
        document.getElementById("longitud").style.color = val.length >= 8 ? "green" : "red";
        document.getElementById("mayus").style.color = /[A-Z]/.test(val) ? "green" : "red";
        document.getElementById("minus").style.color = /[a-z]/.test(val) ? "green" : "red";
        document.getElementById("numero").style.color = /\d/.test(val) ? "green" : "red";
        document.getElementById("simbolo").style.color = /[@$!%*?&]/.test(val) ? "green" : "red";
    });
</script>
                    <a class="agriss">Ingresa tu fecha de nacimiento</a>
                   <input id="fechaNacimiento" name="fechaNacimiento" type="date" class="inputb" required />
                   
                        <div class="g-recaptcha" data-sitekey="6LekpaQrAAAAAPSWSdbj7GVPBQfPdII4GbCbeSbj"></div>
                    </form>
                    <asp:Button ID="btnRegistrar" runat="server" Text="Registrarse" CssClass="registro_is" OnClick="btnRegistrar_Click" />
                    <a class="agrisp" href="inicio_de_sesion.aspx">Iniciar sesión</a>
                </div>
                <div class="inicio-image">
                    <img src="Resources\imag_inicio\perrito_laptop.svg" />
                </div>
            </div>

        </main>
    <!-- Cuerpo -->
        </form>
    <!-- Pie de página -->
    <footer class="footer">
        <div class="redes">
            <img src="Resources\imag_inicio\facebook.svg">
            <img src="Resources\imag_inicio\instagram2.svg">
            <img src="Resources\imag_inicio\youtube.svg">
        </div>
        <button class="ayuda">?</button>
    </footer>
    <!-- Pie de página -->
   
</body>
</html>
