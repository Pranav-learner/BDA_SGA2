<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>Oops! Something went wrong</h1>
            <a href="javascript:history.back()" class="btn btn-primary">Go Back</a>
        </header>

        <div class="error-msg">
            ${errorMessage}
        </div>
    </div>
</body>
</html>
