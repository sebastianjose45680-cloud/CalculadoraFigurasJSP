<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Collections"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado - Calculadora de Figuras Geométricas</title>
        <style>
body {
       font-family: Arial, sans-serif;
       margin: 30px;
       line-height: 1.5;           
}

.caja {
       border: 1px solid #ccc;
       padding: 20px;
       border-radius: 8px;
       max-width: 550px;         
}
            
.error {
        color: #b00020;
        font-weight: bold;        
}
            
.btn-volver {
        display: inline-block;
        margin-top: 15px;
        padding: 8px 16px;
        text-decoration: none;
        background-color: #222;
        color: #fff;
        border-radius: 4px;        
}

          
        </style>
    </head>
    <body>
        <div class="caja">
            <h1>Resultado del Análisis</h1>

            <%
                // Arreglo con los nombres de los campos enviados desde index.jsp
                String[] nombresCampos = {"valor1", "valor2", "valor3", "valor4"};
                List<Double> valoresValidos = new ArrayList<>();
                boolean huboErrorFormato = false;
                boolean huboValorNoPositivo = false;

                // Recorrer cada campo recibido y filtrar solo los que tienen contenido
                for (String campo : nombresCampos) {
                    String dato = request.getParameter(campo);

                    if (dato != null && !dato.trim().isEmpty()) {
                        try {
                            
                            // Permitir coma o punto decimal 
                            double numero = Double.parseDouble(dato.trim().replace(",", "."));

                            // Validar que sea un número finito y mayor que cero 
                            if (Double.isNaN(numero) || Double.isInfinite(numero) || numero <= 0) {
                                huboValorNoPositivo = true;
                            } else {
                                valoresValidos.add(numero);
                            }
                        } catch (NumberFormatException e) {
                            // Si se ingresó algo que no es un número válido
                            huboErrorFormato = true;
                        }
                    }
                }

                // Tolerancia para comparar números decimales con igualdad
                double eps = 1e-6;
                int cantidad = valoresValidos.size();

                if (huboErrorFormato) {
            %>
                    <p class="error">Error: Uno o más campos contienen valores no numéricos válidos.</p>
            <%
                } else if (huboValorNoPositivo) {
            %>
                    <p class="error">Error: Todos los valores ingresados deben ser números mayores que cero (0).</p>
            <%
                } else if (cantidad == 1) {

                    // 1 valor válido -> Círculo (el valor corresponde al radio)
                    double radio = valoresValidos.get(0);
                    double diametro = 2 * radio;
                    double circunferencia = 2 * Math.PI * radio;
                    double area = Math.PI * Math.pow(radio, 2);
            %>
                    <h2>Figura identificada: Círculo</h2>
                    <p><strong>Radio:</strong> <%= String.format("%.2f", radio) %></p>
                    <p><strong>Diámetro:</strong> <%= String.format("%.2f", diametro) %></p>
                    <p><strong>Circunferencia:</strong> <%= String.format("%.2f", circunferencia) %></p>
                    <p><strong>Área:</strong> <%= String.format("%.2f", area) %></p>
            <%
                } else if (cantidad == 3) {
                    // 3 valores válidos -> Triángulo (en cualquier orden)
                    double a = valoresValidos.get(0);
                    double b = valoresValidos.get(1);
                    double c = valoresValidos.get(2);

                    // Verificar desigualdad triangular para comprobar que los 3 lados formen un triángulo
                    if ((a + b > c) && (a + c > b) && (b + c > a)) {
                        String tipoTriangulo;
                        boolean abIgual = Math.abs(a - b) < eps;
                        boolean bcIgual = Math.abs(b - c) < eps;
                        boolean acIgual = Math.abs(a - c) < eps;

                        if (abIgual && bcIgual) {
                            tipoTriangulo = "Triángulo Equilátero";
                        } else if (abIgual || bcIgual || acIgual) {
                            tipoTriangulo = "Triángulo Isósceles";
                        } else {
                            tipoTriangulo = "Triángulo Escaleno";
                        }

                        // Fórmula de Herón para calcular el área del triángulo
                        double semiperimetro = (a + b + c) / 2.0;
                        double area = Math.sqrt(
                            semiperimetro *
                            (semiperimetro - a) *
                            (semiperimetro - b) *
                            (semiperimetro - c)
                        );
            %>
                        <h2>Figura identificada: <%= tipoTriangulo %></h2>
                        <p><strong>Lados ingresados:</strong>
                            <%= String.format("%.2f", a) %>,
                            <%= String.format("%.2f", b) %>,
                            <%= String.format("%.2f", c) %>
                        </p>
                        <p><strong>Semiperímetro:</strong> <%= String.format("%.2f", semiperimetro) %></p>
                        <p><strong>Área (Fórmula de Herón):</strong> <%= String.format("%.2f", area) %></p>
            <%
                    } else {
            %>
                        <p class="error">Error: Los tres valores ingresados no cumplen la desigualdad triangular para formar un triángulo válido.</p>
            <%
                    }
                } else if (cantidad == 4) {
                    // 4 valores válidos -> Ordenamos de menor a mayor para analizar lados iguales
                    Collections.sort(valoresValidos);
                    double v0 = valoresValidos.get(0);
                    double v1 = valoresValidos.get(1);
                    double v2 = valoresValidos.get(2);
                    double v3 = valoresValidos.get(3);

                    boolean todosIguales = (Math.abs(v0 - v1) < eps) &&
                                           (Math.abs(v1 - v2) < eps) &&
                                           (Math.abs(v2 - v3) < eps);

                    boolean dosParesIguales = (Math.abs(v0 - v1) < eps) &&
                                              (Math.abs(v2 - v3) < eps) &&
                                              (Math.abs(v0 - v2) >= eps);

                    if (todosIguales) {
                        // Cuadrado: 4 valores iguales
                        double lado = v0;
                        double perimetro = lado * 4;
                        double area = Math.pow(lado, 2);
            %>
                        <h2>Figura identificada: Cuadrado</h2>
                        <p><strong>Lado:</strong> <%= String.format("%.2f", lado) %></p>
                        <p><strong>Perímetro:</strong> <%= String.format("%.2f", perimetro) %></p>
                        <p><strong>Área:</strong> <%= String.format("%.2f", area) %></p>
            <%
                    } else if (dosParesIguales) {
                        // Rectángulo: dos pares de lados iguales
                        double base = v2;
                        double altura = v0;
                        double perimetro = 2 * (base + altura);
                        double area = base * altura;
            %>
                        <h2>Figura identificada: Rectángulo</h2>
                        <p><strong>Base:</strong> <%= String.format("%.2f", base) %></p>
                        <p><strong>Altura:</strong> <%= String.format("%.2f", altura) %></p>
                        <p><strong>Perímetro:</strong> <%= String.format("%.2f", perimetro) %></p>
                        <p><strong>Área:</strong> <%= String.format("%.2f", area) %></p>
            <%
                    } else {
            %>
                        <p class="error">Los cuatro valores ingresados no corresponden ni a un cuadrado (4 lados iguales) ni a un rectángulo (2 pares de lados iguales).</p>
            <%
                    }
                } else {
                    // 0 valores o 2 valores ingresados
            %>
                    <p class="error">No hay valor(es) ingresado(s). Ingrese 1 valor para círculo, 3 para triángulo o 4 para cuadrado/rectángulo.</p>
            <%
                }
            %>

            <a class="btn-volver" href="index.jsp">Volver al formulario</a>
        </div>
    </body>
</html>