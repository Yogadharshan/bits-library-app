<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>books</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; padding: 30px; }
    h1, h2 { color: #2c3e50; }
    table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); margin-bottom: 40px; }
    th { background: #8e44ad; color: white; padding: 12px; }
    td { padding: 10px 12px; border-bottom: 1px solid #eee; }
    tr:hover { background: #f9f0ff; }
    a.btn { padding: 8px 16px; background: #8e44ad; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; }
    a.edit-btn { background: #27ae60; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
  </style>
</head>
<body>
  <div class="top-bar">
    <h1>books</h1>
    <a href="/books/add" class="btn">+ add book</a>
  </div>
  <table>
    <tr><th>id</th><th>title</th><th>genre</th><th>year</th><th>author</th><th>action</th></tr>
    <c:forEach var="b" items="${books}">
      <tr>
        <td>${b.id}</td>
        <td>${b.title}</td>
        <td>${b.genre}</td>
        <td>${b.publishedYear}</td>
        <td>${b.author.name}</td>
        <td><a href="/books/edit/${b.id}" class="btn edit-btn">edit</a></td>
      </tr>
    </c:forEach>
  </table>

  <h2>inner join view (book + author)</h2>
  <table>
    <tr><th>title</th><th>genre</th><th>year</th><th>author name</th></tr>
    <c:forEach var="row" items="${joinData}">
      <tr>
        <td>${row[0]}</td>
        <td>${row[1]}</td>
        <td>${row[2]}</td>
        <td>${row[3]}</td>
      </tr>
    </c:forEach>
  </table>
</body>
</html>