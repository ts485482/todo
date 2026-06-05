<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <style>
        body { text-align: center; font-family: 'Malgun Gothic', Arial, sans-serif; margin: 40px; background-color: #ffffff; color: #000000;}
        h2{ padding-bottom: 10px; color: #ffffff; background-color: rgb(0, 174, 255); border-radius: 20px; }
        .input-box{ margin: 25px 0; }
        input[type="text"] {padding: 8px; width: 250px; border: 1px solid #000000; font-size: 14px; }
        button { padding: 8px 15px; background-color: rgb(0, 114, 221); color: #ffffff; border: none; cursor: pointer; font-size: 14px; }
        button:hover { background-color: rgb(0, 132, 255); }
        table { 
            border-collapse: separate; /* collapse에서 separate로 변경 */
            border-spacing: 0;         /* 셀 간격 제거 */
            width: 100%; 
            margin-top: 15px; 
            border-radius: 20px;       /* 테이블 모서리 깎기 */
            overflow: hidden;          /* 내부 th, td가 모서리 밖으로 나가지 못하게 잘라냄 */
        }
        th, td { padding: 10px; text-align: left; font-size: 16px; }
        td { background-color: rgb(209, 209, 209); }
        th { background-color: rgb(0, 174, 255); font-weight: bold; text-align: center; }
        .text-center { text-align: center; }
        .btn-delete { padding: 4px 8px; background-color: #ff3333; color: #ffffff; font-size: 12px; border-radius: 3px; }
        .btn-delete:hover { background-color: #cc0000; }
    </style>
</head>
<body>
    <h2>${pageTitle}</h2>

    <div class="input-box">
        <form action="/todo/add.do" method="post">
            <input type="text" name="task" placeholder="새로운 할 일을 입력하세요" required>
            <button type="submit">추가</button>
        </form>
    </div>

    <h3>현재 진행할 과제 목록</h3>
    <table style="border-radius: 30px;">
        <thead>
            <tr>
                <th style="width:15%;">번호</th>
                <th style="width:65%;">할 일 내용</th>
                <th style="width:20%;">관리</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${todos}" varStatus="loop">
                <tr>
                    <td class="text-center">${loop.count}</td>
                    <td><c:out value="${item}"/></td>
                    <td class="text-center">
                        <form action="/todo/delete.do" method="post" style="margin:0;">
                            <input type="hidden" name="index" value="${loop.index}">
                            <button type="submit" class="btn-delete">삭제</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
</body>
</html>