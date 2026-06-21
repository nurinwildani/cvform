<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Curriculum Vitae</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background:#ffd6e8;
            margin:0;
            padding:30px;
        }

        .actions{
            text-align:center;
            margin-bottom:20px;
        }

        .actions button{
            background:#d63384;
            color:white;
            border:none;
            padding:12px 20px;
            margin:0 5px;
            border-radius:8px;
            cursor:pointer;
            font-size:15px;
        }

        .actions button:hover{
            background:#c2186a;
        }

        .cv{
            width:900px;
            margin:auto;
            background:white;
            border-radius:15px;
            overflow:hidden;
            box-shadow:0 0 15px rgba(0,0,0,0.15);
        }

        .header{
            background:#d63384;
            color:white;
            padding:30px;
            display:flex;
            align-items:center;
        }

        .profile{
            width:140px;
            height:140px;
            border-radius:50%;
            object-fit:cover;
            border:4px solid white;
            margin-right:25px;
        }

        .name{
            font-size:32px;
            font-weight:bold;
        }

        .contact{
            margin-top:10px;
            line-height:1.8;
        }

        .content{
            display:flex;
        }

        .left{
            width:35%;
            background:#fff5fa;
            padding:25px;
            box-sizing:border-box;
        }

        .right{
            width:65%;
            padding:25px;
            box-sizing:border-box;
        }

        .section{
            margin-bottom:25px;
        }

        .section h2{
            color:#d63384;
            border-bottom:2px solid #d63384;
            padding-bottom:5px;
            margin-bottom:10px;
        }

        .info{
            line-height:1.8;
        }

        @media print {
            .actions{
                display:none;
            }

            body{
                background:white;
                padding:0;
            }

            .cv{
                width:100%;
                box-shadow:none;
                border-radius:0;
            }
        }
    </style>
</head>

<body>

    <div class="actions">
        <button onclick="window.print()">🖨 Print / Save as PDF</button>
        <button onclick="history.back()">✏ Edit CV</button>
    </div>

    <div class="cv">

        <div class="header">

            <img src="${pageContext.request.contextPath}/${cvData.photoPath}" class="profile" alt="Profile Picture">

            <div>
                <div class="name">${cvData.name}</div>

                <div class="contact">
                    📧 ${cvData.email}<br>
                    📱 ${cvData.phone}
                </div>
            </div>

        </div>

        <div class="content">

            <div class="left">

                <div class="section">
                    <h2>Skills</h2>
                    <div class="info">
                        ${cvData.skills}
                    </div>
                </div>

                <div class="section">
                    <h2>Education</h2>
                    <div class="info">
                        ${cvData.education}
                    </div>
                </div>

            </div>

            <div class="right">

                <div class="section">
                    <h2>Profile Summary</h2>
                    <div class="info">
                        ${cvData.summary}
                    </div>
                </div>

                <div class="section">
                    <h2>Work Experience</h2>
                    <div class="info">
                        ${cvData.experience}
                    </div>
                </div>

            </div>

        </div>

    </div>
    </body>
</html>