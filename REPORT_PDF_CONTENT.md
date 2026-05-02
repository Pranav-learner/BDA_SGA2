# Project Report: Student and Course Management System

## 1. Entity Relationship Design
The system manages two primary entities: **Student** and **Course**.

- **Relationship**: A **Many-to-Many** relationship is implemented. A student can enroll in multiple courses, and a course can have multiple students.
- **Join Table**: The relationship is managed via a join table named `student_courses` containing `student_id` and `course_id`.

### Entity Attributes:
- **Student**: `id`, `name`, `email`, `age`.
- **Course**: `id`, `title`, `code`, `credits`.

---

## 2. Implementation Details

### A. Create Operation
- **Form**: Implemented in `student-form.jsp` and `course-form.jsp`.
- **Controller**: `StudentController` and `CourseController` handle `@PostMapping("/save")`.
- **Validation**: JPA constraints and a Global Exception Handler manage data integrity (e.g., unique email/course code).

### B. Read Operation
- **Listing**: Standard listing via `findAll()` in the service layer.
- **Inner Join**: A custom query `SELECT s FROM Student s INNER JOIN s.courses c` is implemented in `StudentRepository` to fetch students enrolled in at least one course.

### C. Update Operation
- **Functionality**: The same forms used for creation are used for updating, prepopulated with existing data via `@PathVariable` in the controller.

---

## 3. Screenshots and Code Snippets

### Custom Inner Join Query:
```java
@Query("SELECT s FROM Student s INNER JOIN s.courses c")
List<Student> findAllStudentsWithCourses();
```

### Data Population Logic:
```java
public void run(String... args) {
    // Populate 10 courses and 10 students with associations
    ...
}
```

---

## 4. Challenges Faced and Solutions

- **Challenge 1: JSP Support in Spring Boot 3**: Spring Boot 3 uses Jakarta EE, which requires updated JSTL dependencies (`jakarta.servlet.jsp.jstl-api` and `glassfish` implementation).
- **Solution**: Added the correct Jakarta-compliant dependencies to `pom.xml`.

- **Challenge 2: Many-to-Many Data Binding**: Binding a list of selected course IDs from a JSP `<select multiple>` to a `Set<Course>` in the entity.
- **Solution**: Used Spring's `@ModelAttribute` which automatically converts IDs to entity proxies if configured correctly, or manually mapped them in the controller.

---

## 5. Testing
- **Unit Tests**: Mockito was used to test the service layer, and `@DataJpaTest` was used to verify the repository queries against an in-memory database.
- **Integration Test**: The application was manually tested by performing CRUD operations via the web interface.
