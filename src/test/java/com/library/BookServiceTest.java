package com.library;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.BookRepository;
import com.library.service.BookService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    @Test
    void testGetAllBooks() {
        Book b = new Book();
        b.setTitle("test book");
        when(bookRepository.findAll()).thenReturn(List.of(b));

        List<Book> result = bookService.getAllBooks();
        assertEquals(1, result.size());
        assertEquals("test book", result.get(0).getTitle());
    }

    @Test
    void testGetBookById() {
        Book b = new Book();
        b.setId(1L);
        b.setTitle("find me");
        when(bookRepository.findById(1L)).thenReturn(Optional.of(b));

        Optional<Book> result = bookService.getBookById(1L);
        assertTrue(result.isPresent());
        assertEquals("find me", result.get().getTitle());
    }

    @Test
    void testSaveBook() {
        Author a = new Author();
        a.setName("some author");

        Book b = new Book();
        b.setTitle("new book");
        b.setAuthor(a);

        when(bookRepository.save(b)).thenReturn(b);

        Book saved = bookService.saveBook(b);
        assertNotNull(saved);
        verify(bookRepository, times(1)).save(b);
    }

    @Test
    void testUpdateBook() {
        Book b = new Book();
        b.setId(1L);
        b.setTitle("updated title");
        when(bookRepository.save(b)).thenReturn(b);

        Book updated = bookService.updateBook(b);
        assertEquals("updated title", updated.getTitle());
    }

    @Test
    void testGetBooksWithAuthors() {
        List<Object[]> mockResult = new ArrayList<>();
        mockResult.add(new Object[]{"test book", "fiction", 2020, "test author"});
        when(bookRepository.findAllBooksWithAuthorName()).thenReturn(mockResult);

        List<Object[]> result = bookService.getBooksWithAuthors();
        assertEquals(1, result.size());
        assertEquals("test book", result.get(0)[0]);
        assertEquals("test author", result.get(0)[3]);
    }
}