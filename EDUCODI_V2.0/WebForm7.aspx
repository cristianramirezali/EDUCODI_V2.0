<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm7.aspx.cs" Inherits="EDUCODI_V2._0.WebForm7" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <title>Donaciones</title>
        <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="Resources/Styles.css">
        <!--font famyli schoolbell-->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Schoolbell&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200&icon_names=lightbulb_2" />
        <!--Liga de iconos fontawesome-->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css" integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    </head>
    <body>
      <script>
        
        function metodoPago(){  
          const metodo = document.getElementById('metodoPago').value;
          const datos = document.getElementById('datosTransferencia');

          
          if (metodo === 'Transferencia') {
            datos.style.display = 'block';
          } else {
            datos.style.display = 'none';
          }
        }
      </script>
    <header class="encabezados">
      <!--Logo-->
    <div class="logo">
      <img src="img/educodi.png" alt="Logo" class="logo"> 
    </div>
    
    <div class="contenedor-derecha">
      <!--Boton de notificacion-->
      <div class="notificacion">
      <a href="#" class="icon-bell">
        <i class="fa-solid fa-bell"></i>
      </a> 
      </div> 
      <!--Perfil usuario-->
      <div class="perfil">
        <a href="Editar.aspx"class="perfil-circu">
          Perfil <img src="img/userDog.jpg" alt="Perfil"  class="perfil-img">
        </a>
      </div>
       <!--Boton salir-->
      <div class="btn-salir">
        <a href="#" class="salir-btn">
        <i class="fa-solid fa-arrow-right-from-bracket"></i>
      </a>
      </div> 
    </div>
  </header>

  
  <div class="inicio-container">
    <div class="div1">
      <nav class="menu">
        <a href="" class="btn azul">
         <img src="Resources\imag_inicio\Aprender.png" alt="Aprender" class="icono"/> Aprender</a>
        <a href="" class="btn verde">
         <img src="Resources\imag_inicio\desafios.png" alt="Desafíos" class="icono"/> Desafíos</a>
        <a href="" class="btn amarillo">
         <img src="Resources\imag_inicio\progreso.png" alt="Progreso" class="icono"/> progreso</a>
        <a href="" class="btn rojo">
          <img src="Resources\imag_inicio\foro.png" alt="Foro" class="icono"/> Foro</a>
      </nav>
    </div>
    <div class="div2">
       <form class="formulario">
        <h2 class="formTitule">¡Tu donación hace la Diferencia!</h2>
        <div class="opciones">
          <button class="opcion1">$30</button>
          <button class="activo">$50</button>
          <button class="opcion2">$100</button>
          <input type="text" class="opcion3" placeholder="Otra cantidad"></input>
        </div>
        <div id="metodoPago" class="container-opcion">
          <select  class="opciones-selection" >
            <option selected>Seleccione el método de pago</option>
            <option value="Transferencia" >Transferencia</option>
            <option value="Paypal" >PayPal</option>
          </select>
          <button type="button" onclick="metodoPago()" class="boton-donacion">¡Donar!</button>
       </div>
       <div id="datosTransferencia"  class="transfer-oculto">
         <!--que muestre los datos bancarios-->
         <h3>Datos Bancarios </h3>
         <p><strong>Banco:  </strong> Bancomer BVVA</p>
         <p><Strong>Cuenta: </Strong> 1234 5678 9012</p>
         <p><strong>Clabe:  </strong> 01452833523522055</p>
       </div>
        <img src="img/perrito.png" alt="Niño programando" class="imagen-nino">
      </form>
    </div>
    <div class="div3">
      <aside class="info">
        <p>
            "Tu donación hace la diferencia. Ayuda a que más personas puedan acceder a la educación en programación con EDUCODI. ¡Vale la pena invertir en el futuro de quienes quieren aprender a programar!"
        </p>
        <p>
           En EDUCODI, creemos que la programación es una habilidad esencial para el futuro. Gracias a tu apoyo y generosidad, podemos continuar ofreciendo recursos educativos accesibles a todas las personas que deseen aprender y desarrollar sus habilidades en programación. Cada donación que recibimos se destina a mejorar nuestra plataforma y expandir nuestras ofertas educativas, garantizando que más personas tengan la oportunidad de cambiar sus vidas a través de la tecnología. Si tienes la pasión por ayudar a los demás a aprender, tu contribución es invaluable. ¡Juntos podemos hacer que el aprendizaje de la programación sea accesible para todos y, de esa manera, transformar vidas! Gracias por ser parte de esta misión.
        </p>
        </aside>
    </div>
  </div>
  
    <footer class="footer">
        <div class="redes">
            <img src="Resources\imag_inicio\facebook.svg">
            <img src="Resources\imag_inicio\instagram2.svg">
            <img src="Resources\imag_inicio\youtube.svg">
        </div>
        <button class="ayuda">?</button>
    </footer>
    </body>
</html>
