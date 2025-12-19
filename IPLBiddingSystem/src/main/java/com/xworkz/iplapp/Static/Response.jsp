<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>IPL Response</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="index.jsp">IPL App</a>
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="Register.jsp">Register</a></li>
            <li class="nav-item"><a class="nav-link" href="email.jsp">Bidder Login</a></li>
        </ul>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-body text-center">

                    <h3 class="mb-4">IPL Registration Result</h3>

                    <c:choose>

                        <c:when test="${not empty successMessage}">
                            <div class="alert alert-success">
                                ${successMessage}
                            </div>

                            <table class="table table-bordered text-start">
                                <tr><th>Name</th><td>${ipl.name}</td></tr>
                                <tr><th>Age</th><td>${ipl.age}</td></tr>
                                <tr><th>Player Type</th><td>${ipl.playerType}</td></tr>
                                <tr><th>State</th><td>${ipl.state}</td></tr>

                                <c:if test="${not empty ipl.battingAvg}">
                                    <tr><th>Batting Avg</th><td>${ipl.battingAvg}</td></tr>
                                </c:if>

                                <c:if test="${not empty ipl.bowlingAvg}">
                                    <tr><th>Bowling Avg</th><td>${ipl.bowlingAvg}</td></tr>
                                </c:if>

                                <c:if test="${not empty ipl.numberOfStumps}">
                                    <tr><th>Stumps</th><td>${ipl.numberOfStumps}</td></tr>
                                </c:if>
                            </table>
                        </c:when>

                        <c:when test="${not empty errorMessage}">
                            <div class="alert alert-danger">
                                ${errorMessage}
                            </div>
                        </c:when>

                        <c:when test="${not empty errorMessage2}">
                            <div class="alert alert-warning">
                                ${errorMessage2}
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="alert alert-secondary">
                                No response available
                            </div>
                        </c:otherwise>

                    </c:choose>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
