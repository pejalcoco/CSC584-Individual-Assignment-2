<%-- 
    Document   : viewProfile
    Created on : Dec 2, 2026, 11:44:31 PM
    Author     : nazac
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Saved Student Profiles</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            min-height: 100vh;
            font-family: 'Inter', 'Segoe UI', Roboto, sans-serif;
            background-color: #1a1a1a;
            margin: 0;
            padding: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
            overflow-x: hidden;
        }

        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url('datc3.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            z-index: -1;
            animation: bgFadeIn 1.2s ease-in-out forwards;
        }

        @keyframes bgFadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .logo {
            display: block;
            max-width: 500px;
            height: auto;
            margin: 10px auto 20px auto;
            background: rgba(255, 255, 255, 0.85);
            padding: 10px 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            animation: fadeInDown 0.8s ease-out forwards;
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .table-container {
            width: 95%;
            max-width: 1200px;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(6px);
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
            animation: fadeInUp 0.8s ease-out forwards;
            overflow-x: auto;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            color: #1a252f;
            margin-top: 0;
            margin-bottom: 20px;
            font-style: italic;
            border-bottom: 3px solid #1d4ed8;
            padding-bottom: 10px;
        }
        
        .search-form {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .search-input {
            width: 260px;
            max-width: 100%;
            padding: 10px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            font-size: 14px;
            outline: none;
        }

        .search-input:focus {
            border-color: #1d4ed8;
            box-shadow: 0 0 0 2px rgba(29, 78, 216, 0.15);
        }
        
        .filter-select {
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            font-size: 14px;
            background-color: white;
            outline: none;
            cursor: pointer;
        }
        .filter-select:focus {
            border-color: #1d4ed8;
            box-shadow: 0 0 0 2px rgba(29, 78, 216, 0.15);
        }

        .search-btn {
            background-color: #1d4ed8;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        .search-btn:hover {
            background-color: #1e40af;
        }

        .reset-btn {
            display: inline-flex;
            align-items: center;
            background-color: #64748b;
            color: white;
            padding: 10px 16px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .reset-btn:hover {
            background-color: #475569;
        }
        
        .alert-deleted{
            background-color: #fee2e2;
            color: #991b1b;
            border: 1px solid #fca5a5;
            padding: 10px 15px;
            border-radius: 6px;
            margin-bottom: 15px;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
            
        }
        
        .alert-success {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #86efac;
            padding: 10px 15px;
            border-radius: 6px;
            margin-bottom: 15px;
            text-align: center;
            font-weight: bold;
            font-size: 14px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
            font-size: 14px;
            background-color: white;
        }

        th, td {
            border: 1px solid #cbd5e1;
            padding: 10px 10px;
            text-align: left;
            vertical-align: middle;
        }

        th {
            background-color: #1d4ed8;
            color: white;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        tr:nth-child(even) {
            background-color: #f8fafc;
        }

        tr:hover {
            background-color: #eff6ff;
        }
        
        .edit-btn {
            display: inline-block;
            background-color: #f59e0b;
            color: white;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 13px;
            font-weight: bold;
            transition: background-color 0.2s ease;
            white-space: nowrap;
            margin-right: 4px;
        }
        .edit-btn:hover {
            background-color: #d97706;
        }
        
        .delete-btn{
            display: inline-block;
            background-color: #dc2626;
            color: white;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 13px;
            font-weight: bold;
            transition: background-color 0.2s ease;
            white-space: nowrap;
        }
        
        .delete-btn:hover {
            background-color: #b91c1c;
        }
        .empty-msg {
            text-align: center;
            color: #64748b;
            font-style: italic;
            padding: 20px;
        }

        .back-btn {
            display: inline-block;
            background-color: #1d4ed8;
            color: white;
            padding: 11px 22px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        .back-btn:hover {
            background-color: #1e40af;
        }
    </style>
</head>
<body>

    <img src="MUHAMMAD FAIZAL.png" alt="UiTM Logo" class="logo">

    <div class="table-container">
        <h2>All Saved Student Profiles</h2>
        
        <form action="ProfileServlet" method="get" class="search-form">
            <input type="text"
                   name="keyword"
                   class="search-input"
                   placeholder="Search by Student ID or Full Name..."
                   value="${param.keyword}">
            
            <select name="programme" class="filter-select">
                <option value="">-- All Programmes --</option>
                <c:forEach var="prog" items="${programmeList}">
                    <option value="${prog}" ${param.programme == prog ? 'selected' : ''}>${prog}</option>
                </c:forEach>
            </select>

            <select name="hobbies" class="filter-select">
                <option value="">-- All Hobbies --</option>
                <c:forEach var="hob" items="${hobbyList}">
                    <option value="${hob}" ${param.hobbies == hob ? 'selected' : ''}>${hob}</option>
                </c:forEach>
            </select>
            
            <button type="submit" class="search-btn">
                <i class="fa-solid fa-magnifying-glass"></i> Search
            </button>
            <c:if test="${not empty param.keyword or not empty param.programme or not empty param.hobbies}">
                <a href="ProfileServlet" class="reset-btn">
                    <i class="fa-solid fa-rotate-left"></i>&nbsp;Reset
                </a>
            </c:if>
        </form>
            
        <c:if test= "${not empty statusMsg}">
            <div class="${msgType == 'success' ? 'alert-success' : 'alert-deleted'}">
                <i class="fa-solid ${msgType == 'success' ? fa-circle-check : 'fa-trash-can'}"></i> ${statusMsg}
            </div>
        </c:if>
            
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Full Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Self-Introduction</th>
                    <th style="text-align: center;">Action</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty profileList}">
                        <c:forEach var="p" items="${profileList}">
                            <tr>
                                <td><strong>${p.studentID}</strong></td>
                                <td>${p.name}</td>
                                <td>${p.programme}</td>
                                <td>${p.email}</td>
                                <td>${p.hobbies}</td>
                                <td>${p.introduction}</td>
                                <td style="text-align: center; white-space: nowrap;">
                                    <a href="ProfileServlet?action=edit&studentID=${p.studentID}" class="edit-btn">
                                        <i class="fa-solid fa-pen-to-square"></i> Edit
                                    </a>
                                    <a href="ProfileServlet?action=delete&studentID=${p.studentID}"
                                       class="delete-btn"
                                       onclick="return confirm('Are you sure you want to delete profile ${p.studentID}?');">
                                        <i class="fa-solid fa-trash"></i> Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="7" class="empty-msg">No student profiles found in the database yet.</td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>

        <div style="text-align: center;">
            <a href="index.html" class="back-btn"><i class="fa-solid fa-plus"></i> Add New Profile</a>
        </div>
    </div>

</body>
</html>