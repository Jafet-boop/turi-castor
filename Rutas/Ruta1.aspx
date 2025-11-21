<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ruta1.aspx.cs" Inherits="Castor.Rutas.Ruta1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ruta1</title>
    <!-- Agregar enlaces a los archivos CSS de Bootstrap -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Agregar estilos para la notificación -->
    <style>
        .toast-container {
            position: fixed;
            bottom: 20px;
            right: 20px;
            z-index: 9999;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Ruta 1</h1>
        <div class="container mt-5">
            <!-- Componente de progreso de Bootstrap -->
            <div class="progress">
                <div id="progressBar" class="progress-bar" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100">0%</div>
            </div>
            <br />
            <!-- Botones para controlar el progreso -->
            <div class="row">
                <div class="col-md-6 text-center">
                    <button id="btnIncrementar" type="button" class="btn btn-primary">Listo</button>
                </div>
                <div class="col-md-6 text-center">
                    <button id="btnReiniciar" type="button" class="btn btn-secondary">Reiniciar</button>
                </div>
            </div>
            <br />
            <!-- Botón para apartar lugar -->
            <div class="row">
                <div class="col text-center">
                    <button id="btnApartarLugar" type="button" class="btn btn-info">Apartar lugar</button>
                </div>
            </div>
        </div>
    </form>

    <!-- Agregar los scripts de Bootstrap y JavaScript -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
    <script>
        $(document).ready(function () {
            // Evento clic para el botón de incrementar
            $("#btnIncrementar").click(function () {
                // Obtener el valor actual del progreso
                var currentProgress = parseInt($("#progressBar").attr("aria-valuenow"));
                // Incrementar el progreso en 25%
                var newProgress = currentProgress + 25;
                // Actualizar el progreso
                $("#progressBar").css("width", newProgress + "%").attr("aria-valuenow", newProgress).text(newProgress + "%");
                // Mostrar notificación cuando el progreso alcanza el 100%
                if (newProgress >= 100) {
                    var toastHTML = '<div class="toast" role="alert" aria-live="assertive" aria-atomic="true" data-delay="5000">' +
                        '<div class="toast-header">' +
                        '<strong class="mr-auto">Notificación</strong>' +
                        '<button type="button" class="ml-2 mb-1 close" data-dismiss="toast" aria-label="Close">' +
                        '<span aria-hidden="true">&times;</span>' +
                        '</button>' +
                        '</div>' +
                        '<div class="toast-body">Destino Completado</div>' +
                        '</div>';
                    $('.toast-container').append(toastHTML);
                    $('.toast').toast('show');
                }
            });

            // Evento clic para el botón de reiniciar
            $("#btnReiniciar").click(function () {
                // Reiniciar el progreso
                $("#progressBar").css("width", "0%").attr("aria-valuenow", 0).text("0%");
            });

            // Evento clic para el botón de apartar lugar (no hace nada)
            $("#btnApartarLugar").click(function () {
                // Este botón no realiza ninguna acción, simplemente está presente
            });
        });
    </script>
    <!-- Contenedor para las notificaciones -->
    <div class="toast-container"></div>
</body>
</html>
