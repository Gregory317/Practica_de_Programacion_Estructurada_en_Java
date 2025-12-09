<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Procesador de Puntajes</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white;
            margin: 0;
            padding: 20px;
        }
        .card{
            background: rgba(255,255,255,0.15);
            padding: 20px;
            border-radius: 12px;
            backdrop-filter: blur(10px);
            width: 50%;
            margin: auto;
            margin-top: 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }
        input[type=number]{
            padding: 10px;
            width: 80px;
            border-radius: 6px;
            border: none;
            text-align: center;
        }
        button{
            padding: 10px 20px;
            margin-top: 15px;
            border-radius: 6px;
            border: none;
            background: #00c6ff;
            color: black;
            cursor: pointer;
            font-weight: bold;
        }
        button:hover{
            background: #72e0ff;
        }
        h2,h3{
            text-align: center;
        }
        .value-box{
            margin: 10px 0;
        }
    </style>

</head>
<body>

<%
    // ===========================================================
    // 1. Detectar si se ingresó la cantidad N
    // ===========================================================
    String cantidadStr = request.getParameter("cantidad");
    int cantidad = 0;

    if (cantidadStr != null) {
        try {
            cantidad = Integer.parseInt(cantidadStr);
        } catch (Exception e) {
            cantidad = 0;
        }
    }
%>

<div class="card">

<%
    // ===========================================================
    // SI NO SE HA INGRESADO LA CANTIDAD, MOSTRAR FORMULARIO 1
    // ===========================================================
    if (cantidadStr == null) {
%>

    <h2>Procesamiento de Puntajes</h2>
    <p>Ingrese la cantidad de valores (entre 5 y 15)</p>

    <form method="post">
        <input type="number" name="cantidad" min="5" max="15" required>
        <br><br>
        <button type="submit">Continuar</button>
    </form>

<%
    } 
    // ===========================================================
    // SI YA SE INGRESÓ LA CANTIDAD, MOSTRAR FORMULARIO 2
    // ===========================================================
    else if (request.getParameter("valoresEnviados") == null) {

        if (cantidad < 5 || cantidad > 15) {
%>
            <h3>Error: la cantidad debe ser de 5 a 15.</h3>
            <a href="procesarPuntajes.jsp"><button>Volver</button></a>
<%
        } else {
%>

    <h2>Ingrese los <%= cantidad %> puntajes (0 a 100)</h2>

    <form method="post">
        <input type="hidden" name="cantidad" value="<%= cantidad %>">
        <input type="hidden" name="valoresEnviados" value="1">

        <%
            for (int i = 0; i < cantidad; i++) {
        %>
            <div class="value-box">
                Puntaje <%= (i+1) %>:
                <input type="number" name="p<%= i %>" min="0" max="100" required>
            </div>
        <%
            }
        %>

        <button type="submit">Procesar Puntajes</button>
    </form>

<%
        }
    }

    // ===========================================================
    // 3. PROCESAR LOS PUNTAJES
    // ===========================================================
    else {

        int[] puntajes = new int[cantidad];

        boolean error = false;

        for (int i = 0; i < cantidad; i++) {
            String v = request.getParameter("p" + i);
            if (v == null) { error = true; break; }

            int p = Integer.parseInt(v);
            if (p < 0 || p > 100) error = true;

            puntajes[i] = p;
        }

        if (error) {
%>
            <h3>Error: todos los puntajes deben estar entre 0 y 100.</h3>
            <a href="procesarPuntajes.jsp"><button>Volver</button></a>
<%
        } else {

            // Procesamiento
            int mayor = puntajes[0];
            int menor = puntajes[0];
            int suma = 0;
            int mayores50 = 0;

            for (int i = 0; i < cantidad; i++) {
                int p = puntajes[i];

                if (p > mayor) mayor = p;
                if (p < menor) menor = p;

                suma += p;
                if (p > 50) mayores50++;
            }

            double promedio = (double) suma / cantidad;
%>

    <h2>Resultados obtenidos</h2>

    <p>Mayor valor: <strong><%= mayor %></strong></p>
    <p>Menor valor: <strong><%= menor %></strong></p>
    <p>Promedio: <strong><%= promedio %></strong></p>
    <p>Cantidad mayores a 50: <strong><%= mayores50 %></strong></p>

    <hr>

    <h3>Valores ingresados:</h3>
    <p>
        <%
            for (int p : puntajes) {
                out.print(p + " | ");
            }
        %>
    </p>

    <br>
    <a href="procesarPuntajes.jsp"><button>Ingresar nuevamente</button></a>

<%
        }
    }
%>

</div>

</body>
</html>
