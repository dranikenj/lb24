<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Вычисление ряда</title>
</head>
<body>

<h2>Вычисление суммы ряда</h2>

<form method="post">
    Введите x: <input type="text" name="x"><br><br>
    Введите верхний предел n: <input type="text" name="n"><br><br>
    <input type="submit" value="Вычислить">
</form>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {
        try {
            double x = Double.parseDouble(request.getParameter("x"));
            int n = Integer.parseInt(request.getParameter("n"));
            double sum = 0;

            for (int i = 0; i <= n; i++) {
                double temp = Math.pow(-1, i) *
                        Math.pow(x, i * 2) /
                        fact(2 * i + 1);
                sum += temp;
            }

%>
            <h3>Результат: <%= sum %></h3>
<%
        } catch (Exception e) {
%>
            <h3 style="color:red;">Ошибка ввода данных!</h3>
<%
        }
    }
%>

<%!  // метод факториала
    public int fact(int f) {
        int result = 1;
        for (int i = 1; i <= f; i++) {
            result *= i;
        }
        return result;
    }
%>

</body>
</html>
