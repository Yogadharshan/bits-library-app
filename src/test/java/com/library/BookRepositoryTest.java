package com.library;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testFindAllBooksWithAuthorName() {
        Author a = new Author();
        a.setName("test author");
        a.setEmail("test@mail.com");
        authorRepository.save(a);

        Book b = new Book();
        b.setTitle("test book");
        b.setGenre("fiction");
        b.setPublishedYear(2020);
        b.setAuthor(a);
        bookRepository.save(b);

        List<Object[]> result = bookRepository.findAllBooksWithAuthorName();
        assertEquals(1, result.size());
        assertEquals("test book", result.get(0)[0]);
        assertEquals("test author", result.get(0)[3]);
    }
}