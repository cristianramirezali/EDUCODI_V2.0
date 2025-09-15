<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="inicio_de_sesion.aspx.cs" Inherits="EDUCODI_V2._0.WebForm2" %>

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
            <div class="inicio-contenedormrg">
                <div class="inicio-text1">
                    <a href="index.aspx" class="botonflecha" style="display: inline-block;">
                        <img src="Resources/imag_inicio/flecha_izquierda5.svg" alt="Flecha izquierda" style="cursor: pointer;">
                    </a>
                    <h1>Iniciar sesión</h1>
                    <input placeholder="Correo" class="input" />
                    <input placeholder="Contraseña" class="input" />
                    <a class="agrisp">Olvide mi contraseña</a>
                    <form action="?" method="POST">
                        <div class="g-recaptcha" data-sitekey="6LckpqQrAAAAAPmGgIwJRiG7H4r6eTKS9_U_mOCC"></div>
                    </form>
                     <asp:Button ID="btnInicio" runat="server" Text="Iniciar sesión" Class="login_is" OnClick="btnInicio_Click" />
                    <a class="agrisp" href="registro_usuario.aspx">Registrarse</a>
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

