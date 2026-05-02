<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>${course.id == null ? 'Add Course' : 'Edit Course'}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>${course.id == null ? 'Add New Course' : 'Edit Course'}</h1>
            <a href="${pageContext.request.contextPath}/courses" class="btn btn-primary">Back to List</a>
        </header>

        <div class="card" style="max-width: 500px; margin: 0 auto;">
            <form action="${pageContext.request.contextPath}/courses/save" method="post">
                <input type="hidden" name="id" value="${course.id}">
                
                <div class="form-group">
                    <label>Course Code</label>
                    <input type="text" name="code" value="${course.code}" required>
                </div>

                <div class="form-group">
                    <label>Title</label>
                    <input type="text" name="title" value="${course.title}" required>
                </div>

                <div class="form-group">
                    <label>Credits</label>
                    <input type="number" name="credits" value="${course.credits}" required>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%;">Save Course</button>
            </form>
        </div>
    </div>
</body>
</html>
