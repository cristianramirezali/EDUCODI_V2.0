<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="acerca_de_nosotros.aspx.cs" Inherits="EDUCODI_V2._0.WebForm4" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>EDUCODI</title>
    <link href="Content/Styles.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Schoolbell&display=swap" rel="stylesheet">
</head>
<body>
     <!-- Encabezado -->
    <header class="header">
        <h1 class="schoolbell-regularBlue">E<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">U<span class="schoolbell-regularBlue">C<span class="schoolbell-regularYellow">O<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">I
        </h1>
        <div class="botones">
     
                <button class="login" onclick="window.location.href='Inicio_sesion.aspx'">Iniciar sesión</button>

         
                <button class="registro" onclick="window.location.href='Registro_ususario.aspx'" href="Registro_ususario.aspx">Registrarse</button>
        
        </div>
    </header>
    <!-- Encabezado -->

    <!-- Cuerpo -->
    <main>
        <h2>Acerca de <span class="schoolbell-regularBlue">E<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">U<span class="schoolbell-regularBlue">C<span class="schoolbell-regularYellow">O<span class="schoolbell-regularRed">D<span class="schoolbell-regularGreen">I
    </h2>

        <!-- Columnas arriba -->
        <section class="fila-superior">
            <img src="Content/img/perrito_educodi.svg" class="imagen-lateral">
            <asp:Repeater ID="rptInfoPrincipal" runat="server">
                <ItemTemplate>
                    <div class="info-principal">
                        <h2><%# Eval("COL_ENCABEZADO") %></h2>
                        <p><%# Eval("COL_INFO") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <img src="Content/img/libros_educodi.svg" class="imagen-lateral">
        </section>
        <!-- Columnas arriba -->

        <!-- Columnas abajo -->
        <div class="info-grid">
            <asp:Repeater ID="rptInfoGrid" runat="server">
                <ItemTemplate>
                    <div class="info-box">
                        <h3><%# Eval("COL_ENCABEZADO") %></h3>
                        <p><%# Eval("COL_INFO") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <!-- Columnas abajo -->

    </main>
    <!-- Cuerpo -->

    <!-- Pie de página -->
    <footer class="footer">
        <div class="redes">
            <img src="https://images.vexels.com/media/users/3/223136/isolated/preview/984f500cf9de4519b02b354346eb72e0-icono-de-facebook-redes-sociales.png">
            <img src="https://icones.pro/wp-content/uploads/2021/02/youtube-icone.png">
        </div>
        <button class="ayuda">?</button>
    </footer>
    <!-- Pie de página -->
</body>
</html>
