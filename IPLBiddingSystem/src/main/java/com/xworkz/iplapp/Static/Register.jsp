<!DOCTYPE html>
<html>
<head>
    <title>IPL Registration</title>


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        .error {
            color: red;
            font-size: 14px;
        }
    </style>

<script>
function onPlayerTypeChange() {

    let type = document.getElementById("playerType").value;

    document.getElementById("battingDiv").style.display = "none";
    document.getElementById("bowlingDiv").style.display = "none";
    document.getElementById("stumpsDiv").style.display = "none";

    clearErrors();

    if (type === "BATSMAN") {
        document.getElementById("battingDiv").style.display = "block";
    }
    else if (type === "BOWLER") {
        document.getElementById("bowlingDiv").style.display = "block";
    }
    else if (type === "WICKET_KEEPER") {
        document.getElementById("stumpsDiv").style.display = "block";
    }
    else if (type === "ALL_ROUNDER") {
        document.getElementById("battingDiv").style.display = "block";
        document.getElementById("bowlingDiv").style.display = "block";
        document.getElementById("stumpsDiv").style.display = "block";
    }
}

function clearErrors() {
    let errors = document.getElementsByClassName("error");
    for (let i = 0; i < errors.length; i++) {
        errors[i].innerHTML = "";
    }
}

function validateForm() {

    clearErrors();
    let isValid = true;

    let name = document.forms["iplForm"]["name"].value.trim();
    let age = document.forms["iplForm"]["age"].value;
    let state = document.forms["iplForm"]["state"].value.trim();
    let playerType = document.getElementById("playerType").value;

    let battingAvg = document.forms["iplForm"]["battingAvg"].value;
    let bowlingAvg = document.forms["iplForm"]["bowlingAvg"].value;
    let stumps = document.forms["iplForm"]["numberOfStumps"].value;

    if (name.length < 3) {
        document.getElementById("nameErr").innerHTML = "Name must be at least 3 characters";
        isValid = false;
    }

    if (age < 18 || age > 50) {
        document.getElementById("ageErr").innerHTML = "Age must be between 18 and 50";
        isValid = false;
    }

    if (state.length < 3) {
        document.getElementById("stateErr").innerHTML = "State must be at least 3 characters";
        isValid = false;
    }

    if (playerType === "") {
        document.getElementById("playerTypeErr").innerHTML = "Select player type";
        isValid = false;
    }

    if (playerType === "BATSMAN" && (battingAvg === "" || battingAvg <= 0)) {
        document.getElementById("battingErr").innerHTML = "Batting average required";
        isValid = false;
    }

    if (playerType === "BOWLER" && (bowlingAvg === "" || bowlingAvg <= 0)) {
        document.getElementById("bowlingErr").innerHTML = "Bowling average required";
        isValid = false;
    }

    if (playerType === "WICKET_KEEPER" && (stumps === "" || stumps < 1)) {
        document.getElementById("stumpsErr").innerHTML = "Stumps must be greater than 0";
        isValid = false;
    }

    if (playerType === "ALL_ROUNDER") {
        if (battingAvg === "" || battingAvg <= 0) {
            document.getElementById("battingErr").innerHTML = "Batting average required";
            isValid = false;
        }
        if (bowlingAvg === "" || bowlingAvg <= 0) {
            document.getElementById("bowlingErr").innerHTML = "Bowling average required";
            isValid = false;
        }
        if (stumps === "" || stumps < 0) {
            document.getElementById("stumpsErr").innerHTML = "Invalid stumps value";
            isValid = false;
        }
    }

    return isValid;
}
</script>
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
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-body">

                    <h3 class="text-center text-primary mb-4">
                        IPL Player Registration
                    </h3>

                    <form name="iplForm" action="register" method="post"
                          onsubmit="return validateForm();">

                        <div class="mb-3">
                            <label class="form-label">Name</label>
                            <input type="text" name="name" class="form-control">
                            <span id="nameErr" class="error"></span>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Age</label>
                            <input type="number" name="age" class="form-control">
                            <span id="ageErr" class="error"></span>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Player Type</label>
                            <select name="playerType" id="playerType"
                                    class="form-select"
                                    onchange="onPlayerTypeChange();">
                                <option value="">-- Select --</option>
                                <option value="BATSMAN">Batsman</option>
                                <option value="BOWLER">Bowler</option>
                                <option value="WICKET_KEEPER">Wicket Keeper</option>
                                <option value="ALL_ROUNDER">All Rounder</option>
                            </select>
                            <span id="playerTypeErr" class="error"></span>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">State</label>
                            <input type="text" name="state" class="form-control">
                            <span id="stateErr" class="error"></span>
                        </div>

                        <div id="battingDiv" class="mb-3" style="display:none;">
                            <label class="form-label">Batting Average</label>
                            <input type="number" step="0.01"
                                   name="battingAvg"
                                   class="form-control">
                            <span id="battingErr" class="error"></span>
                        </div>

                        <div id="bowlingDiv" class="mb-3" style="display:none;">
                            <label class="form-label">Bowling Average</label>
                            <input type="number" step="0.01"
                                   name="bowlingAvg"
                                   class="form-control">
                            <span id="bowlingErr" class="error"></span>
                        </div>

                        <div id="stumpsDiv" class="mb-3" style="display:none;">
                            <label class="form-label">Number of Stumps</label>
                            <input type="number"
                                   name="numberOfStumps"
                                   class="form-control">
                            <span id="stumpsErr" class="error"></span>
                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100 mt-3">
                            Register Player
                        </button>

                    </form>

                </div>
            </div>

        </div>
    </div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
