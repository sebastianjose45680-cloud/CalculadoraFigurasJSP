
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Calculadora Figuras Geometricas</title>
    <style>
        button {
                width: 80px;
                height: 35px;
                border-radius: 25px;
                display: block;
                margin-top: 20px;
}
    </style>
    </head>
    <body>
        <h1>Calcular Figura Geometrica</h1>
        <form action="procesarFigura.jsp" method="POST">
            
            <label for="valor1"><h3>Valor 1:</h3></label>
            <input type="number" step="any" name="valor1" id="valor1"></input>
     
             <label for="valor2"><h3>Valor 2:</h3></label>
             <input type="number" step="any" name="valor2" id="valor2"></input>
       
             <label for="valor3"><h3>Valor 3:</h3></label>
             <input type="number" step="any" name="valor3" id="valor3"></input>
           
             <label for="valor4"><h3>Valor 4:</h3></label>
             <input type="number" step="any" name="valor4" id="valor4"></input>
             
             <button type="submit">Enviar</button>
             <button type="reset">Limpiar</button>
        </form>
    </body>
</html>
