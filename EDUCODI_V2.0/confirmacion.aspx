<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="confirmacion.aspx.cs" Inherits="EDUCODI_V2._0.WebForm6" %>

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
                    <h1>¡Bienvenido a Educodi!</h1>
                                       <a class="agrisp" href="inicio_de_sesion.aspx">Iniciar sesión</a>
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