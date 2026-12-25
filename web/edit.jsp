<%-- 
    Document   : edit
    Created on : Nov 14, 2026
    Author     : Kamil Fahmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Student Profile</title>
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

            .form-card {
                width: 100%;
                max-width: 560px;
                padding: 40px;
                background: rgba(0, 0, 0, 0.55);
                box-shadow: 0 15px 25px rgba(0, 0, 0, 0.6);
                border-radius: 12px;
                backdrop-filter: blur(8px);
            }

            h1 {
                margin: 0 0 24px 0;
                text-align: center;
                font-size: 1.65rem;
                color: #03e9f4;
            }

            .form-group {
                margin-bottom: 16px;
            }

            label {
                display: block;
                font-size: 0.85rem;
                font-weight: 700;
                color: #03e9f4;
                margin-bottom: 6px;
            }

            input[type="text"],
            input[type="email"],
            textarea {
                width: 100%;
                padding: 10px 14px;
                border-radius: 8px;
                border: 1px solid rgba(255, 255, 255, 0.25);
                background: rgba(255, 255, 255, 0.08);
                color: #fff;
                font-family: inherit;
                font-size: 0.95rem;
            }

            input[readonly] {
                opacity: 0.65;
                cursor: not-allowed;
            }

            .checkbox-group {
                display: flex;
                flex-wrap: wrap;
                gap: 12px;
                margin-top: 6px;
            }

            .checkbox-group label {
                display: flex;
                align-items: center;
                gap: 6px;
                color: #fff;
                font-weight: 500;
                cursor: pointer;
            }

            .btn-row {
                display: flex;
                gap: 12px;
                margin-top: 24px;
            }

            button, .cancel-btn {
                flex: 1;
                padding: 12px;
                border-radius: 10px;
                font-weight: 700;
                font-size: 0.95rem;
                text-align: center;
                text-decoration: none;
                cursor: pointer;
                transition: 0.3s;
            }

            button {
                border: 1.5px solid #03e9f4;
                background: #03e9f4;
                color: #141e30;
            }

            button:hover {
                box-shadow: 0 0 15px rgba(3, 233, 244, 0.6);
            }

            .cancel-btn {
                border: 1.5px solid rgba(255, 255, 255, 0.3);
                color: #fff;
                background: transparent;
            }

            .cancel-btn:hover {
                background: rgba(255, 255, 255, 0.1);
            }
        </style>
    </head>
    <body>
        <div class="form-card">
            <h1>Edit Student Profile</h1>
            <form action="ProfileServlet" method="POST">
                <input type="hidden" name="action" value="update">

                <div class="form-group">
                    <label>Student ID (Read-Only)</label>
                    <input type="text" name="studentId" value="${editProfile.studentId}" readonly>
                </div>

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="${editProfile.name}" required>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" value="${editProfile.email}" required>
                </div>

                <div class="form-group">
                    <label>Programme</label>
                    <input type="text" name="programme" value="${editProfile.programme}" required>
                </div>

                <div class="form-group">
                    <label>Hobbies</label>
                    <div class="checkbox-group">
                        <label><input type="checkbox" name="hobbies" value="Coding" <c:if test="${fn:contains(editProfile.hobbies, 'Coding')}">checked</c:if>> Coding</label>
                        <label><input type="checkbox" name="hobbies" value="Reading" <c:if test="${fn:contains(editProfile.hobbies, 'Reading')}">checked</c:if>> Reading</label>
                        <label><input type="checkbox" name="hobbies" value="Gaming" <c:if test="${fn:contains(editProfile.hobbies, 'Gaming')}">checked</c:if>> Gaming</label>
                        <label><input type="checkbox" name="hobbies" value="Sports" <c:if test="${fn:contains(editProfile.hobbies, 'Sports')}">checked</c:if>> Sports</label>
                        <label><input type="checkbox" name="hobbies" value="Music" <c:if test="${fn:contains(editProfile.hobbies, 'Music')}">checked</c:if>> Music</label>
                    </div>
                </div>

                <div class="form-group">
                    <label>Self Introduction</label>
                    <textarea name="intro" rows="3">${editProfile.intro}</textarea>
                </div>

                <div class="btn-row">
                    <a href="ProfileServlet?action=view" class="cancel-btn">Cancel</a>
                    <button type="submit">Save Changes</button>
                </div>
            </form>
        </div>
    </body>
</html>