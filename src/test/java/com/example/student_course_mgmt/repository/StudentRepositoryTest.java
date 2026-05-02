package com.example.student_course_mgmt.repository;

import com.example.student_course_mgmt.model.Course;
import com.example.student_course_mgmt.model.Student;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class StudentRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private StudentRepository studentRepository;

    @Test
    public void whenFindAllStudentsWithCourses_thenReturnOnlyEnrolledStudents() {
        // Given
        Course course = Course.builder().title("CS").code("CS101").credits(4).build();
        entityManager.persist(course);

        Student s1 = Student.builder().name("Enrolled").email("e@ex.com").age(20).build();
        s1.addCourse(course);
        entityManager.persist(s1);

        Student s2 = Student.builder().name("Not Enrolled").email("n@ex.com").age(21).build();
        entityManager.persist(s2);

        entityManager.flush();

        // When
        List<Student> result = studentRepository.findAllStudentsWithCourses();

        // Then
        assertThat(result).hasSize(1);
        assertThat(result.get(0).getName()).isEqualTo("Enrolled");
    }
}
