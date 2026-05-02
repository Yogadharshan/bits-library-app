<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <title>add author</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; display: flex; justify-content: center; padding: 50px; }
    .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 400px; }
    h2 { color: #2c3e50; margin-bottom: 20px; }
    label { display: block; margin-bottom: 4px; color: #555; font-size: 14px; }
    input { width: 100%; padding: 10px; margin-bottom: 16px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
    button { width: 100%; padding: 12px; background: #2c3e50; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 16px; }
    .error { color: red; margin-bottom: 12px; font-size: 14px; }
  </style>
</head>
<body>
  <div class="card">
    <h2>add author</h2>
    <c:if test="${not empty error}">
      <p class="error">${error}</p>
    </c:if>
    <form action="/authors/add" method="post">
      <label>name</label>
      <input type="text" name="name" value="${author.name}" required />
      <label>email</label>
      <input type="email" name="email" value="${author.email}" required />
      <button type="submit">save</button>
    </form>
  </div>
</body>
</html>