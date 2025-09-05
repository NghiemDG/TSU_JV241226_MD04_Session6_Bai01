<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 9/6/2025
  Time: 6:47 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thêm Mới Phim</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            padding: 40px 20px;
        }

        .form-container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .form-title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }

        .form-input, .form-textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-input:focus, .form-textarea:focus {
            outline: none;
            border-color: #4285f4;
        }

        .form-textarea {
            height: 80px;
            resize: vertical;
        }

        .submit-btn {
            width: 100%;
            background-color: #4285f4;
            color: white;
            border: none;
            padding: 15px;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background-color: #3367d6;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h1 class="form-title">Thêm Mới Phim</h1>

    <form>
        <div class="form-group">
            <label class="form-label">Tiêu Đề:</label>
            <input type="text" class="form-input" name="title">
        </div>

        <div class="form-group">
            <label class="form-label">Đạo Diễn:</label>
            <input type="text" class="form-input" name="director">
        </div>

        <div class="form-group">
            <label class="form-label">Thể Loại:</label>
            <input type="text" class="form-input" name="genre">
        </div>

        <div class="form-group">
            <label class="form-label">Mô Tả:</label>
            <textarea class="form-textarea" name="description"></textarea>
        </div>

        <div class="form-group">
            <label class="form-label">Thời Gian (phút):</label>
            <input type="number" class="form-input" name="duration">
        </div>

        <div class="form-group">
            <label class="form-label">Ngôn Ngữ:</label>
            <input type="text" class="form-input" name="language">
        </div>

        <button type="submit" class="submit-btn">Thêm Phim</button>
    </form>
</div>
</body>
</html>