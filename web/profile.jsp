<%-- 
    Document   : profile
    Created on : Nov 14, 2026
    Author     : Kamil Fahmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Profile Summary</title>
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

            .profile-card {
                width: 100%;
                max-width: 680px;
                padding: 40px;
                background: rgba(0, 0, 0, 0.55);
                box-shadow: 0 15px 25px rgba(0, 0, 0, 0.6);
                border-radius: 12px;
                backdrop-filter: blur(8px);
            }

            .app-badge {
                text-align: center;
                font-size: 0.75rem;
                font-weight: 700;
                letter-spacing: 2px;
                text-transform: uppercase;
                color: #03e9f4;
                margin-bottom: 6px;
            }

            h1 {
                margin: 0 0 28px 0;
                text-align: center;
                font-size: 1.75rem;
                font-weight: 700;
                color: #fff;
            }

            .error-banner {
                background: rgba(239, 68, 68, 0.18);
                border: 1px solid #ef4444;
                color: #fca5a5;
                padding: 10px 14px;
                border-radius: 8px;
                margin-bottom: 16px;
                font-size: 0.9rem;
            }

            .info-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 14px;
                margin-bottom: 14px;
            }

            .info-box {
                background: rgba(255, 255, 255, 0.07);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 8px;
                padding: 12px 16px;
                margin-bottom: 14px;
            }

            .info-grid .info-box {
                margin-bottom: 0;
            }

            .info-label {
                font-size: 0.75rem;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.8px;
                color: #03e9f4;
                margin-bottom: 4px;
            }

            .info-value {
                font-size: 1rem;
                font-weight: 600;
                color: #fff;
                word-break: break-word;
            }

            .btn-wrapper {
                margin-top: 28px;
                display: flex;
                gap: 12px;
                justify-content: center;
                flex-wrap: wrap;
            }

            .btn {
                display: inline-block;
                padding: 12px 24px;
                border: 1.5px solid #03e9f4;
                border-radius: 10px;
                background: rgba(3, 233, 244, 0.12);
                color: #03e9f4;
                text-decoration: none;
                font-weight: 700;
                font-size: 0.95rem;
                transition: 0.3s;
            }

            .btn:hover {
                background: #03e9f4;
                color: #141e30;
            }
        </style>
    </head>
    <body>
        <div class="profile-card">
            <div class="app-badge">Profile Saved Successfully</div>
            <h1>Student Profile Summary</h1>

            <c:if test="${not empty dbError}">
                <div class="error-banner">
                    <strong>Database Notice:</strong> ${dbError}
                </div>
            </c:if>

            <div class="info-box">
                <div class="info-label">Full Name</div>
                <div class="info-value">${profile.name}</div>
            </div>

            <div class="info-grid">
                <div class="info-box">
                    <div class="info-label">Student ID</div>
                    <div class="info-value">${profile.studentId}</div>
                </div>
                <div class="info-box">
                    <div class="info-label">Email Address</div>
                    <div class="info-value">${profile.email}</div>
                </div>
            </div>

            <div class="info-box">
                <div class="info-label">Programme</div>
                <div class="info-value">${profile.programme}</div>
            </div>

            <div class="info-box">
                <div class="info-label">Hobbies</div>
                <div class="info-value">${profile.hobbies}</div>
            </div>

            <div class="info-box">
                <div class="info-label">Self Introduction</div>
                <div class="info-value">${empty profile.intro ? 'No introduction provided.' : profile.intro}</div>
            </div>

            <div class="btn-wrapper">
                <a href="index.html" class="btn">+ Register Another</a>
                <a href="ProfileServlet?action=view" class="btn">View All Profiles</a>
            </div>
        </div>
    </body>
</html>