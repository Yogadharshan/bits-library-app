package com.library;

import com.library.entity.Author;
import com.library.repository.AuthorRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testSaveAndFindAuthor() {
        Author a = new Author();
        a.setName("test author");
        a.setEmail("test@mail.com");
        authorRepository.save(a);

        List<Author> authors = authorRepository.findAll();
        assertEquals(1, authors.size());
        assertEquals("test@mail.com", authors.get(0).getEmail());
    }

    @Test
    void testExistsByEmail() {
        Author a = new Author();
        a.setName("another");
        a.setEmail("exists@mail.com");
        authorRepository.save(a);

        assertTrue(authorRepository.existsByEmail("exists@mail.com"));
        assertFalse(authorRepository.existsByEmail("nope@mail.com"));
    }
}