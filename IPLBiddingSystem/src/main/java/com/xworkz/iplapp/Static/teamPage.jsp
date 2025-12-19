<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>IPL Team Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="index.jsp">IPL App</a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                <a class="nav-link" href="Register.jsp">Register</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="email.jsp">Bidder Login</a>
            </li>
        </ul>
    </div>
</nav>
<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow mb-4">
        <div class="card-body text-center">
            <h2 class="text-primary fw-bold">
                ${team.name} - Welcome
            </h2>
        </div>
    </div>


    <div class="card shadow">
        <div class="card-header bg-dark text-white">
            <h4 class="mb-0">Players List</h4>
        </div>

        <div class="card-body">


            <c:if test="${empty players}">
                <div class="alert alert-warning text-center">
                    No players found
                </div>
            </c:if>

            <!-- Players Table -->
            <c:if test="${not empty players}">
                <table class="table table-bordered table-hover text-center align-middle">
                    <thead class="table-secondary">
                    <tr>
                        <th>Name</th>
                        <th>Age</th>
                        <th>Player Type</th>
                        <th>State</th>
                        <th>Bid</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach items="${players}" var="p">
                        <tr>
                            <td>${p.name}</td>
                            <td>${p.age}</td>
                            <td>${p.playerType}</td>
                            <td>${p.state}</td>
                            <td>
                                <form action="bidPage.jsp" method="get">
                                    <input type="hidden" name="playerName" value="${p.name}">
                                    <button type="submit" class="btn btn-success btn-sm">
                                        Bid
                                    </button>
                                </form>
                            </td>

                        </tr>

                    </c:forEach>
                    </tbody>
                </table>
            </c:if>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
