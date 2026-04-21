<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
  <title>Student Page</title>
</head>
<body>
  <h2>List of student</h2>

  <table border="1">
    <tr>
      <th>Id</th>
      <th>Name</th>
      <th>Age</th>
      <th>GPA</th>
      <th>Evaluation</th>
    </tr>
    <c:forEach items="${students}" var="student">
      <tr>
        <td>${student.id}</td>
        <td>${student.name}</td>
        <td>${student.age}</td>
        <td>${student.gpa}</td>
        <td>
          <c:choose>
            <c:when test="${student.gpa >= 9}">
              <p>Excellent</p>
            </c:when>
            <c:when test="${student.gpa >= 8}">
              <p>Good</p>
            </c:when>
            <c:otherwise>
              <p>Normal</p>
            </c:otherwise>
          </c:choose>
        </td>
      </tr>
    </c:forEach>
  </table>
</body>
</html>
