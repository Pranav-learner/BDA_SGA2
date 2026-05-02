package com.example.student_course_mgmt.config;

import com.example.student_course_mgmt.model.Course;
import com.example.student_course_mgmt.model.Student;
import com.example.student_course_mgmt.repository.CourseRepository;
import com.example.student_course_mgmt.repository.StudentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Configuration;

import java.util.List;

@Configuration
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final StudentRepository studentRepository;
    private final CourseRepository courseRepository;

    @Override
    public void run(String... args) throws Exception {
        if (courseRepository.count() == 0) {
            Course c1 = Course.builder().title("Mathematics").code("MATH101").credits(4).build();
            Course c2 = Course.builder().title("Physics").code("PHYS101").credits(4).build();
            Course c3 = Course.builder().title("Computer Science").code("CS101").credits(4).build();
            Course c4 = Course.builder().title("History").code("HIST101").credits(3).build();
            Course c5 = Course.builder().title("Biology").code("BIO101").credits(3).build();
            Course c6 = Course.builder().title("Chemistry").code("CHEM101").credits(4).build();
            Course c7 = Course.builder().title("Economics").code("ECON101").credits(3).build();
            Course c8 = Course.builder().title("Literature").code("LIT101").credits(3).build();
            Course c9 = Course.builder().title("Philosophy").code("PHIL101").credits(3).build();
            Course c10 = Course.builder().title("Psychology").code("PSY101").credits(3).build();

            courseRepository.saveAll(List.of(c1, c2, c3, c4, c5, c6, c7, c8, c9, c10));

            Student s1 = Student.builder().name("John Doe").email("john@example.com").age(20).build();
            Student s2 = Student.builder().name("Jane Smith").email("jane@example.com").age(21).build();
            Student s3 = Student.builder().name("Alice Johnson").email("alice@example.com").age(19).build();
            Student s4 = Student.builder().name("Bob Brown").email("bob@example.com").age(22).build();
            Student s5 = Student.builder().name("Charlie Davis").email("charlie@example.com").age(20).build();
            Student s6 = Student.builder().name("Diana Evans").email("diana@example.com").age(21).build();
            Student s7 = Student.builder().name("Ethan Wright").email("ethan@example.com").age(22).build();
            Student s8 = Student.builder().name("Fiona Clark").email("fiona@example.com").age(19).build();
            Student s9 = Student.builder().name("George Miller").email("george@example.com").age(20).build();
            Student s10 = Student.builder().name("Hannah Scott").email("hannah@example.com").age(21).build();

            s1.addCourse(c1); s1.addCourse(c3);
            s2.addCourse(c2); s2.addCourse(c3);
            s3.addCourse(c1); s3.addCourse(c5);
            s4.addCourse(c6);
            s5.addCourse(c7); s5.addCourse(c10);
            s6.addCourse(c8);
            s7.addCourse(c9);
            s8.addCourse(c1); s8.addCourse(c2);
            s9.addCourse(c3); s9.addCourse(c4);
            s10.addCourse(c10);

            studentRepository.saveAll(List.of(s1, s2, s3, s4, s5, s6, s7, s8, s9, s10));
        }
    }
}
