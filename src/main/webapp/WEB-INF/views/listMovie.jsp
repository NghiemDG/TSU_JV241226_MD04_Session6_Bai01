<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 9/6/2025
  Time: 6:45 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Phim</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .header {
            background-color: #e8e8e8;
            padding: 15px 20px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
        }

        .add-movie-btn {
            background-color: #4285f4;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            margin: 20px;
            cursor: pointer;
            font-size: 14px;
        }

        .add-movie-btn:hover {
            background-color: #3367d6;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #4285f4;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        .action-buttons {
            display: flex;
            gap: 5px;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            font-weight: bold;
        }

        .btn-edit {
            background-color: #4285f4;
            color: white;
        }

        .btn-edit:hover {
            background-color: #3367d6;
        }

        .btn-delete {
            background-color: #db4437;
            color: white;
        }

        .btn-delete:hover {
            background-color: #c23321;
        }

        .text-center {
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        Danh Sách Phim
    </div>

    <button class="add-movie-btn">Thêm Mới Phim</button>

    <table>
        <thead>
        <tr>
            <th>Mã phim</th>
            <th>Tiêu Đề</th>
            <th>Đạo Diễn</th>
            <th>Thể Loại</th>
            <th>Thời Lượng</th>
            <th>Nguồn Gốc</th>
            <th>Hành Động</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td class="text-center">1</td>
            <td>King Kong</td>
            <td>Nguyễn Công Hường</td>
            <td>phiêu lưu hành động</td>
            <td class="text-center">150</td>
            <td>Việt Nam</td>
            <td>
                <div class="action-buttons">
                    <button class="btn btn-edit">Sửa</button>
                    <button class="btn btn-delete">Xóa</button>
                </div>
            </td>
        </tr>
        <tr>
            <td class="text-center">2</td>
            <td>Fast and Furious 7</td>
            <td>Jon Nguyễn</td>
            <td>Đua xe, hành động</td>
            <td class="text-center">160</td>
            <td>American</td>
            <td>
                <div class="action-buttons">
                    <button class="btn btn-edit">Sửa</button>
                    <button class="btn btn-delete">Xóa</button>
                </div>
            </td>
        </tr>
        <tr>
            <td class="text-center">7</td>
            <td>avatar 2</td>
            <td>Jony Nguyễn</td>
            <td>khoa học viễn tưởng</td>
            <td class="text-center">120</td>
            <td>Việt Nam</td>
            <td>
                <div class="action-buttons">
                    <button class="btn btn-edit">Sửa</button>
                    <button class="btn btn-delete">Xóa</button>
                </div>
            </td>
        </tr>
        </tbody>
    </table>
</div>
</body>
</html>