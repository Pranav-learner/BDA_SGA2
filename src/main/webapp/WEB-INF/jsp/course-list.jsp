<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Course Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>Course List</h1>
            <a href="${pageContext.request.contextPath}/courses/add" class="btn btn-primary">Add Course</a>
        </header>

        <nav>
            <a href="${pageContext.request.contextPath}/students">All Students</a>
            <a href="${pageContext.request.contextPath}/courses">All Courses</a>
        </nav>

        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Code</th>
                        <th>Title</th>
                        <th>Credits</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="course" items="${courses}">
                        <tr>
                            <td>${course.id}</td>
                            <td>${course.code}</td>
                            <td>${course.title}</td>
                            <td>${course.credits}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/courses/edit/${course.id}" class="btn btn-primary btn-sm">Edit</a>
                                <a href="${pageContext.request.contextPath}/courses/delete/${course.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
