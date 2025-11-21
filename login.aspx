<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Castor.login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Iniciar sesión</title>
    <!-- Enlaces a los archivos CSS de Bootstrap -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Estilos personalizados -->
    <style>
        body {
            background-color: #E6E6FA; /* Fondo en verde pastel */
        }
        .container {
            margin-top: 100px;
            max-width: 400px;
        }
        .form-group label {
            color: #007BFF; /* Texto en azul */
        }
        .btn-iniciar {
            background-color: #28A745; /* Botón en verde */
            border-color: #28A745;
            color: #FFF; /* Texto en blanco */
        }
        .btn-iniciar:hover {
            background-color: #218838; /* Cambio de color al pasar el mouse */
            border-color: #1E7E34;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2 class="text-center mb-4">Iniciar sesión</h2>
            <div class="form-group">
                <label for="txtCorreo">Correo electrónico</label>
                <input type="email" class="form-control" id="txtCorreo" placeholder="Ingrese su correo electrónico" required />
            </div>
            <div class="form-group">
                <label for="txtContraseña">Contraseña</label>
                <input type="password" class="form-control" id="txtContraseña" placeholder="Ingrese su contraseña" required />
            </div>
            <!-- Se cambió el tipo de botón de "submit" a "button" -->
            <button type="button" class="btn btn-block btn-iniciar" id="btnIniciar">Iniciar sesión</button>
        </div>
    </form>

    <!-- Scripts de Bootstrap y JavaScript -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        // Evento clic para el botón de inicio de sesión
        $("#btnIniciar").click(function () {
            // Obtener los valores de correo electrónico y contraseña
            var correo = $("#txtCorreo").val();
            var contraseña = $("#txtContraseña").val();
            // Validar si los campos no están vacíos
            if (correo !== "" && contraseña !== "") {
                // Redireccionar al usuario a la página index.aspx
                window.location.href = "index.aspx";
            } else {
                // Mostrar mensaje de error si los campos están vacíos
                alert("Por favor, complete todos los campos.");
            }
        });
    </script>
</body>
</html>
