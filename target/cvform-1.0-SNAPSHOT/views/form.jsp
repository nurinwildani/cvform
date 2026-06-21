<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
    <head>
        <title>CV Form</title>

        <style>
            body {
                background-color: #ffd6e8;
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
            }

            .container {
                width: 600px;
                margin: 40px auto;
                background: white;
                padding: 25px;
                border-radius: 12px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }

            h1 {
                text-align: center;
                color: #d63384;
            }

            label {
                font-weight: bold;
            }

            input, textarea {
                width: 100%;
                padding: 10px;
                margin-top: 5px;
                margin-bottom: 15px;
                border-radius: 8px;
                box-sizing: border-box;
            }

            textarea {
                resize: vertical;
                height: 100px; 
            }

            .btn {
                background-color: #d63384;
                color: white;
                padding: 12px;
                border: none;
                width: 100%;
                border-radius: 8px;
                cursor: pointer;
                font-size: 16px;
            }

            .btn:hover {
                background-color: #c2186a;
            }
        </style>
    </head>

    <body>

        <div class="container">
            <h1>CV Form</h1>

            <form action="${pageContext.request.contextPath}/CVServlet" method="post" enctype="multipart/form-data">
                <label>Profile Picture</label>
                <input type="file" name="photo" accept="image/*">

                <label>Name</label>
                <input type="text" name="name" value="Evangeline Maria Jane">

                <label>Email</label>
                <input type="email" name="email" value="evangelinemj@gmail.com">

                <label>Phone</label>
                <input type="text" name="phone" value="011-10578702">

                <label>Education</label>
                <textarea name="education">- Bachelor of Computer Science (Hons.), Universiti Teknologi MARA (UiTM) [CGPA: 3.75]&#10;- Matriculation in Science (Module III), Penang Matriculation College (KMPP) [CGPA: 3.85]</textarea>
                <label>Skills</label>
                <textarea name="skills">1. Good at writing clean data processing scripts using Python.&#10;2. Exposed to the fundamentals of machine learning algorithms, statistical data analysis and predictive modeling techniques.&#10;3. Proficient in using visualization tools like Tableau and Power BI.&#10;4. Possess strong critical thinking skills and can work efficiently under tight project deadlines.</textarea>

                <label>Profile Summary</label>
                <textarea name="summary">A computer science graduate from UiTM with a strong analytical mindset and a solid foundation in statistical computing. I am deeply interested in Fintech, Big Data analytics, and AI applications, and I am passionate about turning raw datasets into actionable business insights. As an aspiring Data Scientist, I am eager to leverage my predictive modeling skills and machine learning knowledge to help organizations build data-driven solutions in a dynamic corporate environment.</textarea>

                <label>Experience</label>
                <textarea name="experience">Data Analyst Intern at Maybank (Group Data Analytics Office)&#10;&#10;During my short internship, I learned how to clean and preprocess large-scale financial datasets to prepare them for predictive modeling. I was exposed to real-world Big Data tools and learned how to build interactive dashboards using Power BI to visualize key financial performance indicators. Additionally, I gained insights into how AI algorithms are applied in Fintech to optimize credit risk assessment and detect fraudulent transactions.</textarea>

                <button type="submit" class="btn">Generate CV</button>
            </form>
        </div> 

    </body>
</html>