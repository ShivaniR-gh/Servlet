<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Place Bid</title>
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
        <div class="col-md-5">

            <div class="card shadow">
                <div class="card-body">

                    <h4 class="text-center mb-3">Place Your Bid</h4>

                    <form action="placeBid" method="post">

                        <div class="mb-3">
                            <label>Player Name</label>
                            <input type="text"
                                   class="form-control"
                                   name="playerName"
                                   value="${param.playerName}"
                                   readonly>
                        </div>

                        <div class="mb-3">
                            <label>Bid Amount</label>
                            <input type="number"
                                   class="form-control"
                                   name="bidAmount"
                                   required min="1">
                        </div>

                        <button type="submit" class="btn btn-primary w-100">
                            Place Bid
                        </button>

                    </form>



                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
