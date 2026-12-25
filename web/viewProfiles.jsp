<%-- 
    Document   : viewProfile
    Created on : Dec 25, 2026, 7:25:18 PM
    Author     : Kamil Fahmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <title>All Registered Profiles</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
            @import url("https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700&display=swap");

            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                padding: 40px 20px;
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                background: linear-gradient(135deg, #141e30, #243b55);
                font-family: "Nunito", sans-serif;
                color: #fff;
            }

            .card {
                width: 100%;
                max-width: 860px;
                padding: 40px;
                background: rgba(0, 0, 0, 0.55);
                box-shadow: 0 15px 25px rgba(0, 0, 0, 0.6);
                border-radius: 12px;
                backdrop-filter: blur(8px);
            }

            h1 {
                margin: 0 0 24px 0;
                text-align: center;
                color: #03e9f4;
            }

            .table-wrapper {
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                font-size: 0.9rem;
            }

            th, td {
                padding: 12px 14px;
                text-align: left;
                border-bottom: 1px solid rgba(255, 255, 255, 0.15);
            }

            th {
                color: #03e9f4;
                font-weight: 700;
                text-transform: uppercase;
                font-size: 0.78rem;
                background: rgba(255, 255, 255, 0.05);
            }

            tr:hover {
                background: rgba(3, 233, 244, 0.07);
            }

            .edit-btn {
                display: inline-block;
                padding: 5px 12px;
                border: 1px solid #03e9f4;
                border-radius: 6px;
                color: #03e9f4;
                text-decoration: none;
                font-weight: 700;
                font-size: 0.82rem;
            }

            .edit-btn:hover {
                background: #03e9f4;
                color: #141e30;
            }

            .btn-wrapper {
                margin-top: 28px;
                text-align: center;
            }

            .back-btn {
                display: inline-block;
                padding: 12px 28px;
                border: 1.5px solid #03e9f4;
                border-radius: 10px;
                background: rgba(3, 233, 244, 0.12);
                color: #03e9f4;
                text-decoration: none;
                font-weight: 700;
            }

            .back-btn:hover {
                background: #03e9f4;
                color: #141e30;
            }

            .profile-search-form {
                display: flex;
                gap: 8px;
                margin-bottom: 24px;
                justify-content: center;
                flex-wrap: wrap;
                align-items: center;
            }

            .profile-search-input {
                padding: 10px 14px;
                border-radius: 8px;
                border: 1px solid rgba(255, 255, 255, 0.25);
                background: rgba(255, 255, 255, 0.08);
                color: #fff;
                font-family: inherit;
                font-size: 0.95rem;
                min-width: 220px;
            }

            .profile-search-btn {
                padding: 10px 16px;
                border: 1.5px solid #03e9f4;
                border-radius: 8px;
                background: rgba(3, 233, 244, 0.12);
                color: #03e9f4;
                font-weight: 700;
                font-size: 0.95rem;
                cursor: pointer;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: 0.3s;
            }

            .profile-search-btn:hover {
                background: #03e9f4;
                color: #141e30;
            }

            .profile-clear-link {
                color: rgba(255, 255, 255, 0.7);
                font-size: 0.9rem;
                text-decoration: underline;
                margin-left: 8px;
            }

            .profile-clear-link:hover {
                color: #fff;
            }
        </style>
    </head>
    
    <body>
        <div class="card">
            <h1>All Registered Profiles</h1>
            <!-- From Uiverse.io by OnlyCodeChannel - https://uiverse.io/OnlyCodeChannel/ugly-penguin-43
                 MIT License, Copyright (c) OnlyCodeChannel (Amine Saradouni) -->
            <form action="ProfileServlet" method="GET" class="profile-search-form">
                <input type="hidden" name="action" value="view">
                <input type="text" name="search" class="profile-search-input" placeholder="Search by name, student ID, or programme..." value="${searchKeyword}">
                <button type="submit" class="profile-search-btn">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                </button>
                <c:if test="${not empty searchKeyword}">
                    <a href="ProfileServlet?action=view" class="profile-clear-link">Clear</a>
                </c:if>
            </form>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Student ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Programme</th>
                            <th>Hobbies</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty profileList}">
                                <c:forEach var="p" items="${profileList}" varStatus="loop">
                                    <tr>
                                        <td>${loop.count}</td>
                                        <td>${p.studentId}</td>
                                        <td>${p.name}</td>
                                        <td>${p.email}</td>
                                        <td>${p.programme}</td>
                                        <td>${p.hobbies}</td>
                                        <td>
                                            <a href="ProfileServlet?action=edit&studentId=${p.studentId}" class="edit-btn">Edit</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" style="text-align:center; color: rgba(255,255,255,0.6);">No records found in database.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <div class="btn-wrapper">
                <a href="index.html" class="back-btn">+ Register New Profile</a>
            </div>
        </div>
    </body>
    
</html>