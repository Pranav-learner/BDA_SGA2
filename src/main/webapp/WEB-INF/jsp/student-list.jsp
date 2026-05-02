<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>${empty title ? 'Student List' : title}</h1>
            <a href="${pageContext.request.contextPath}/students/add" class="btn btn-primary">Add Student</a>
        </header>

        <nav>
            <a href="${pageContext.request.contextPath}/students">All Students</a>
            <a href="${pageContext.request.contextPath}/students/enrolled">Enrolled Students (Join)</a>
            <a href="${pageContext.request.contextPath}/courses">All Courses</a>
        </nav>

        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Age</th>
                        <th>Courses</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.id}</td>
                            <td>${student.name}</td>
                            <td>${student.email}</td>
                            <td>${student.age}</td>
                            <td>
                                <c:forEach var="course" items="${student.courses}">
                                    <span class="badge">${course.code}</span>
                                </c:forEach>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/students/edit/${student.id}" class="btn btn-primary btn-sm">Edit</a>
                                <a href="${pageContext.request.contextPath}/students/delete/${student.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
