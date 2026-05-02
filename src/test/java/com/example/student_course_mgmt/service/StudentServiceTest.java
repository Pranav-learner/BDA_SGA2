package com.example.student_course_mgmt.service;

import com.example.student_course_mgmt.model.Student;
import com.example.student_course_mgmt.repository.StudentRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class StudentServiceTest {

    @Mock
    private StudentRepository studentRepository;

    @InjectMocks
    private StudentService studentService;

    @Test
    public void whenSaveStudent_thenStudentIsReturned() {
        Student student = Student.builder().name("Test").email("test@example.com").age(20).build();
        when(studentRepository.save(any(Student.class))).thenReturn(student);

        Student saved = studentService.saveStudent(student);

        assertThat(saved.getName()).isEqualTo("Test");
        verify(studentRepository, times(1)).save(student);
    }

    @Test
    public void whenGetAll_thenReturnList() {
        Student student = Student.builder().name("Test").build();
        when(studentRepository.findAll()).thenReturn(List.of(student));

        List<Student> students = studentService.getAllStudents();

        assertThat(students).hasSize(1);
        assertThat(students.get(0).getName()).isEqualTo("Test");
    }

    @Test
    public void whenGetById_thenReturnStudent() {
        Student student = Student.builder().id(1L).name("Test").build();
        when(studentRepository.findById(1L)).thenReturn(Optional.of(student));

        Student found = studentService.getStudentById(1L);

        assertThat(found.getName()).isEqualTo("Test");
    }
}
