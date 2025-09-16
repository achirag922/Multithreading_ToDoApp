<%--
  Created by IntelliJ IDEA.
  User: ChiragAgarwal
  Date: 26-08-2025
  Time: 15:34
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page isELIgnored="false" %>
<!doctype html>
<html lang="en">
<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">

    <title><c:out value="${page }"></c:out></title>
</head>
<body>

<div class="container mt-3">
    <h1 class="text-center">Welcome to TODO Manager</h1>

    <c:if test="${not empty msg }">
        <div class="alert alert-success">
            <b><c:out value="${msg }"/>
        </div>
    </c:if>

    <div class="row mt-5">
        <div class="col-md-2">
            <div class="list-group">
                <a href="#" class="list-group-item list-group-item-action">Menu</a>
                <a href='<c:url value='/add'></c:url>' class="list-group-item list-group-item-action">Add Todo</a>
                <a href='<c:url value='/home'></c:url>' class="list-group-item list-group-item-action">View Todo</a>
            </div>
        </div>
        <div class="col-md-10">
<%--            <h3 class="text-center">Content</h3>--%>
<%--            <h1><c:out value="${page }"></c:out></h1>--%>
            <c:if test="${page=='home'}">
                <h1 class="text-center">All ToDo's</h1>
                <c:forEach items="${todos }" var="t">
                    <div class="card">
                        <div class="card-body">
                            <h3>
                                <c:out value="${t.toDoTitle} "></c:out>
                            </h3>
                            <p>
                                <c:out value="${t.toDoContent} "></c:out>
                            </p>
                        </div>

                    </div>

                </c:forEach>

            </c:if>

            <c:if test="${page=='add'}">
                <h1 class="text-center">Add ToDo's</h1>
                <br>
                <form:form action="saveToDo" method="post" modelAttribute="todo">
                    <div class="form-group">
                        <form:input path="toDoTitle" cssClass="form-control" placeholder="Enter your todo title"/>
                    </div>

                    <div class="form-group">
                        <form:textarea path="toDoContent" cssClass="form-control" placeholder="Enter yout todo content" cssStyle="height: 300px;"/>
                    </div>

                    <div class="container text-center">
                        <button class="btn btn-outline-success">Add Todo</button>
                    </div>

                </form:form>


            </c:if>
        </div>

    </div>
</div>


<%--<h1>Hello, world!</h1>--%>

<!-- Optional JavaScript -->
<!-- jQuery first, then Popper.js, then Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
</body>
</html>
