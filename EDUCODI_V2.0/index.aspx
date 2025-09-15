<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="EDUCODI_V2._0.WebForm1" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>EDUCODI</title>
    <link href="Resources/Styles.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Schoolbell&display=swap" rel="stylesheet">
</head>
<body>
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
        <div class="inicio-container">
            <div class="inicio-text">
                <h1>¡ Aprende a programar jugando !</h1>
                <button onclick="location.href='inicio_de_sesion.aspx'" class="login_is">Iniciar sesión</button>
                <button onclick="location.href='registro_usuario.aspx'" class="registro_is">Registrarse</button>
                <a class="agrisp" href="sobre_nosotros.aspx">Sobre nosotros</a>
            </div>
            <div class="inicio-image">
               <div class="animacion-container" aria-label="Niños programando"></div>
            </div>
        </div>

    </main>
    <!-- Cuerpo -->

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
