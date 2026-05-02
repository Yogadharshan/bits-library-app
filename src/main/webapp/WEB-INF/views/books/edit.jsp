<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>edit book</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; display: flex; justify-content: center; padding: 50px; }
    .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 420px; }
    h2 { color: #27ae60; }
    label { display: block; margin-bottom: 4px; color: #555; font-size: 14px; }
    input, select { width: 100%; padding: 10px; margin-bottom: 16px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
    button { width: 100%; padding: 12px; background: #27ae60; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 16px; }
  </style>
</head>
<body>
  <div class="card">
    <h2>edit book</h2>
    <form action="/books/edit/${book.id}" method="post">
      <label>title</label>
      <input type="text" name="title" value="${book.title}" required />
      <label>genre</label>
      <input type="text" name="genre" value="${book.genre}" />
      <label>published year</label>
      <input type="number" name="publishedYear" value="${book.publishedYear}" />
      <label>author</label>
      <select name="authorId">
        <c:forEach var="a" items="${authors}">
          <option value="${a.id}" ${a.id == book.author.id ? 'selected' : ''}>${a.name}</option>
        </c:forEach>
      </select>
      <button type="submit">update</button>
    </form>
  </div>
</body>
</html>