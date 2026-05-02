package com.library.repository;

import com.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface BookRepository extends JpaRepository<Book, Long> {

    // custom inner join query - returns book title, genre, year, author name
    @Query("SELECT b.title, b.genre, b.publishedYear, a.name FROM Book b INNER JOIN b.author a")
    List<Object[]> findAllBooksWithAuthorName();
}