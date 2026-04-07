<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="LogisticaPresentacion.Presentacion.Pages.Registro" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <!-- FUENTE TITULO -->
    <link href="https://fonts.googleapis.com/css2?family=Lily+Script+One&display=swap" rel="stylesheet">

    <!-- ICONOS -->
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Registro</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Poppins', sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;

    /* MISMO FONDO DEL LOGIN */
    background: url("/Pages/MULTIMEDIA/IMAGEEVORIA.jpg") no-repeat center center/cover;
}

/* TITULO */
h1{
    position: absolute;
    top: 30px;
    left: 50%;
    transform: translateX(-50%);
    color: white;
    font-size: 75px;
    font-family: "Lily Script One", system-ui;
    text-shadow: 0 4px 15px rgba(0,0,0,0.3);
}

/* CONTENEDOR */
form{
    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(20px);
    border-radius:20px;
    padding:50px 40px;
    width:420px;
    text-align:center;
    box-shadow: 0 10px 40px rgba(0,0,0,0.2);
    margin-top: 80px;
}

/* TITULO FORM */
h2{
    color:white;
    font-weight:500;
    margin-bottom:30px;
    font-size:22px;
    letter-spacing: 2px;
}

/* INPUTS CON ICONOS */
.icon-input{
    position: relative;
    margin-bottom:20px;
}

.icon-input span{
    position: absolute;
    left: 10px;
    top: 50%;
    transform: translateY(-50%);
    color: white;
    font-size: 20px;
    opacity: 0.8;
}

.icon-input input{
    width: 100%;
    padding: 12px 12px 12px 40px;
    border: none;
    border-bottom: 2px solid rgba(255,255,255,0.6);
    background: transparent;
    color: white;
    outline: none;
    font-size:14px;
}

.icon-input input::placeholder{
    color: rgba(255,255,255,0.7);
    letter-spacing: 1px;
}

/* BOTON */
.btn{
    width:100%;
    padding:14px;
    border:none;
    border-radius:10px;
    background:#d96c6c;
    color:white;
    font-weight:600;
    margin-top:20px;
    cursor:pointer;
    transition:0.3s;
    font-size:15px;
}

.btn:hover{
    background:#c85a5a;
}

/* MENSAJE */
.mensaje{
    margin-top:10px;
    color:white;
}

/* LINK */
.link{
    margin-top:15px;
}

.link a{
    color:#800020; /* VINOTINTO */
    font-size:13px;
    text-decoration:none;
    font-weight:600;
}

.link a:hover{
    color:#a8324a;
}

</style>
</head>

<body>

    <!-- TITULO -->
    <h1>¡Hello New User!</h1>

    <form id="form1" runat="server">

        <h2>CREA TU CUENTA</h2>

        <div class="icon-input">
            <span class="material-symbols-outlined">person</span>
            <asp:TextBox ID="txtNombre" runat="server" placeholder="USER NAME"></asp:TextBox>
        </div>

        <div class="icon-input">
            <span class="material-symbols-outlined">mail</span>
            <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email" placeholder="EMAIL"></asp:TextBox>
        </div>

        <div class="icon-input">
            <span class="material-symbols-outlined">lock</span>
            <asp:TextBox ID="txtContrasena" runat="server" TextMode="Password" placeholder="PASSWORD"></asp:TextBox>
        </div>

        <asp:Button ID="btnRegistrar" runat="server" Text="Crear" CssClass="btn" OnClick="btnRegistrar_Click" />

        <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje"></asp:Label>

        <div class="link">
            <a href="Login.aspx">¿Ya tienes cuenta? Inicia sesión</a>
        </div>

    </form>

</body>
</html>