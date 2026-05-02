<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <title>edit author</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background: #f4f6f9; display: flex; justify-content: center; padding: 50px; }
    .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 400px; }
    h2 { color: #2c3e50; }
    label { display: block; margin-bottom: 4px; color: #555; font-size: 14px; }
    input { width: 100%; padding: 10px; margin-bottom: 16px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
    button { width: 100%; padding: 12px; background: #27ae60; color: white; border: none; border-radius: 6px; cursor: pointer; font-size: 16px; }
  </style>
</head>
<body>
  <div class="card">
    <h2>edit author</h2>
    <form action="/authors/edit/${author.id}" method="post">
      <label>name</label>
      <input type="text" name="name" value="${author.name}" required />
      <label>email</label>
      <input type="email" name="email" value="${author.email}" required />
      <button type="submit">update</button>
    </form>
  </div>
</body>
</html>