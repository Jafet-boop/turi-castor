<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Castor.index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <!-- Agregar los enlaces a los archivos CSS de Bootstrap -->
    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Agregar estilo personalizado para el navbar -->
    <style>
        .navbar-custom {
            background-color: #D4E157;
        }
        .container-fluid {
            background-color: #E6E6FA; /* Verde pastel */
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar personalizado -->
        <nav class="navbar navbar-expand-lg navbar-light navbar-custom">
            <a class="navbar-brand" href="#">TuriCastor</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#">Perfil</a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Contenido de la página -->
        <div class="container-fluid mt-4">
            <h2 class="text-center mb-4">Rutas</h2>
            <div class="row">
                <div class="col-md-12 col-lg-4 mb-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">Ruta 1</h5>
                            <p class="card-text">De Margaritas a UTP.</p>
                            <a href="Rutas/Ruta1.aspx" class="btn btn-primary">Apartar lugares</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 col-lg-4 mb-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">Ruta 2</h5>
                            <p class="card-text">De Chachapa a UTP.</p>
                            <a href="Rutas/Ruta2.aspx" class="btn btn-primary">Apartar lugares</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 col-lg-4 mb-4">
                    <div class="card">
                        <div class="card-body">
                            <h5 class="card-title">Ruta 3</h5>
                            <p class="card-text">De Tlaxcalanzingo a UTP.</p>
                            <a href="Rutas/Ruta3.aspx" class="btn btn-primary">Apartar lugares</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Imagen grande -->
        <div class="container-fluid mt-4">
            <img src="Imagenes/utp.png" class="img-fluid" alt="UTP">
        </div>
    </form>

    <!-- Agregar los scripts de Bootstrap -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.16.0/umd/popper.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
