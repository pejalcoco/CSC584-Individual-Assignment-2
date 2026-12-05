<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student Profile</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: 'Inter', 'Segoe UI', Roboto, sans-serif;
            background-color: #eef2f5;
            margin: 30px;
        }

        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background-image: url('datc3.jpg');
            background-size: cover;
            background-position: center;
            z-index: -1;
        }

        .logo {
            display: block;
            max-width: 500px;
            height: auto;
            margin: 0 auto 15px auto;
            background: rgba(255, 255, 255, 0.85);
            padding: 10px 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .card {
            width: 500px;
            max-width: 90%;
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            margin: 0 auto;
        }

        h2 {
            text-align: center;
            color: #1d4ed8;
            border-bottom: 2px solid #1d4ed8;
            padding-bottom: 10px;
            margin-top: 0;
            font-style: italic;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            color: #334155;
            font-size: 14px;
        }

        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
        }

        input[readonly] {
            background-color: #e2e8f0;
            color: #475569;
            cursor: not-allowed;
            font-weight: bold;
        }

        textarea {
            resize: vertical;
            min-height: 80px;
        }

        .btn-group {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .update-btn {
            flex: 1;
            background-color: #16a34a;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 5px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        .update-btn:hover {
            background-color: #15803d;
        }

        .cancel-btn {
            flex: 1;
            text-align: center;
            background-color: #64748b;
            color: white;
            padding: 12px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 15px;
            font-weight: bold;
            transition: background-color 0.2s ease;
        }

        .cancel-btn:hover {
            background-color: #475569;
        }
    </style>
</head>
<body>

    <img src="MUHAMMAD FAIZAL.png" alt="UiTM Logo" class="logo">

    <div class="card">
        <h2><i class="fa-solid fa-pen-to-square"></i> Edit Student Profile</h2>

        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="update">

            <div class="form-group">
                <label>Student ID (Cannot be changed):</label>
                <input type="text" name="studentID" value="${profile.studentID}" readonly>
            </div>

            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="name" value="${profile.name}" required>
            </div>

            <div class="form-group">
                <label>Programme:</label>
                <input type="text" name="programme" value="${profile.programme}" required>
            </div>

            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" value="${profile.email}" required>
            </div>

            <div class="form-group">
                <label>Hobbies:</label>
                <input type="text" name="hobbies" value="${profile.hobbies}" required>
            </div>

            <div class="form-group">
                <label>Short Self-Introduction:</label>
                <textarea name="introduction" required>${profile.introduction}</textarea>
            </div>

            <div class="btn-group">
                <button type="submit" class="update-btn">
                    <i class="fa-solid fa-floppy-disk"></i> Save Changes
                </button>
                <a href="ProfileServlet" class="cancel-btn">Cancel</a>
            </div>
        </form>
    </div>

</body>
</html>