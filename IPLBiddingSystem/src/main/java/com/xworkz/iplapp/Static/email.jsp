<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Bidder Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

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

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">

            <div class="card shadow">
                <div class="card-body">

                    <h4 class="text-center text-primary mb-3">
                        Bidder / Team Login
                    </h4>

                    <form action="teamLogin" method="post">

                        <div class="mb-3">
                            <label class="form-label">Team Email</label>
                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   placeholder="Enter team email"
                                   required>
                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100">
                            Login
                        </button>
                    </form>

                    <!-- ERROR MESSAGE -->
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger mt-3 text-center">
                            ${errorMessage}
                        </div>
                    </c:if>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
