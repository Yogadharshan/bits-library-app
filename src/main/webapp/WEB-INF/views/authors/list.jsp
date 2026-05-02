<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>authors</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; padding: 30px; }
    h1 { color: #2c3e50; }
    table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    th { background: #2c3e50; color: white; padding: 12px; }
    td { padding: 10px 12px; border-bottom: 1px solid #eee; }
    tr:hover { background: #f0f4ff; }
    a.btn { padding: 8px 16px; background: #3498db; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; }
    a.edit-btn { background: #27ae60; }
    .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
  </style>
</head>
<body>
  <div class="top-bar">
    <h1>authors</h1>
    <a href="/authors/add" class="btn">+ add author</a>
  </div>
  <table>
    <tr><th>id</th><th>name</th><th>email</th><th>action</th></tr>
    <c:forEach var="a" items="${authors}">
      <tr>
        <td>${a.id}</td>
        <td>${a.name}</td>
        <td>${a.email}</td>
        <td><a href="/authors/edit/${a.id}" class="btn edit-btn">edit</a></td>
      </tr>
    </c:forEach>
  </table>
</body>
</html>