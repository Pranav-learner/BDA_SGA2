<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>${student.id == null ? 'Add Student' : 'Edit Student'}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>${student.id == null ? 'Add New Student' : 'Edit Student'}</h1>
            <a href="${pageContext.request.contextPath}/students" class="btn btn-primary">Back to List</a>
        </header>

        <div class="card" style="max-width: 500px; margin: 0 auto;">
            <form action="${pageContext.request.contextPath}/students/save" method="post">
                <input type="hidden" name="id" value="${student.id}">
                
                <div class="form-group">
                    <label>Name</label>
                    <input type="text" name="name" value="${student.name}" required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" value="${student.email}" required>
                </div>

                <div class="form-group">
                    <label>Age</label>
                    <input type="number" name="age" value="${student.age}" required>
                </div>

                <div class="form-group">
                    <label>Courses (Hold Ctrl to select multiple)</label>
                    <select name="courses" multiple style="height: 150px;">
                        <c:forEach var="course" items="${allCourses}">
                            <c:set var="selected" value="false" />
                            <c:forEach var="sCourse" items="${student.courses}">
                                <c:if test="${sCourse.id == course.id}">
                                    <c:set var="selected" value="true" />
                                </c:if>
                            </c:forEach>
                            <option value="${course.id}" ${selected ? 'selected' : ''}>
                                ${course.code} - ${course.title}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%;">Save Student</button>
            </form>
        </div>
    </div>
</body>
</html>
