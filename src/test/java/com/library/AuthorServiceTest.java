package com.library;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;

import com.library.entity.Author;
import com.library.repository.AuthorRepository;
import com.library.service.AuthorService;

@ExtendWith(MockitoExtension.class)
public class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    @Test
    void testGetAllAuthors() {
        Author a = new Author();
        a.setName("test author");
        when(authorRepository.findAll()).thenReturn(List.of(a));

        List<Author> result = authorService.getAllAuthors();
        assertEquals(1, result.size());
        assertEquals("test author", result.get(0).getName());
    }

    @Test
    void testSaveAuthor_duplicateEmail_throwsException() {
        Author a = new Author();
        a.setEmail("dup@mail.com");
        when(authorRepository.existsByEmail("dup@mail.com")).thenReturn(true);

        assertThrows(DataIntegrityViolationException.class, () -> authorService.saveAuthor(a));
    }

    @Test
    void testSaveAuthor_success() {
        Author a = new Author();
        a.setEmail("new@mail.com");
        when(authorRepository.existsByEmail("new@mail.com")).thenReturn(false);
        when(authorRepository.save(a)).thenReturn(a);

        Author saved = authorService.saveAuthor(a);
        assertNotNull(saved);
        verify(authorRepository, times(1)).save(a);
    }
}