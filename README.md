# CSC584-Individual-Assignment-2
# Student Profile Management System (CSC584)

## Student Information
* **Student Name:** [MUHAMMAD FAIZAL BIN NOR HAZANI]
* **Student ID:** [2025382145]
* **Course:** CSC584 – Enterprise Programming
This Java based student profile web app uses HTML, CSS, and JSP for its interface, while Java Servlets/JSP handle back end logic. Built using NetBeans, it runs on GlassFish Server 4.1.1. To execute, open the project in NetBeans, select Clean and Build, then click Run. Access it via browser at http://localhost:8080/profile/ to submit data.




\## 📌 Project Description

A Java EE web-based Student Profile Management System developed using NetBeans 8.2, GlassFish Server, Java Servlets, JSP, JSTL, and JavaDB (Apache Derby). The system implements full CRUD (Create, Read, Update, Delete) operations alongside dynamic searching and multi criteria filtering using secure `PreparedStatement` SQL queries.



\---



\## 🛠️ Technologies Used

\- \*\*Programming Language:\*\* Java (Servlet) \& JSP (JavaServer Pages)

\- \*\*Frontend:\*\* HTML, CSS, JavaScript

\- \*\*IDE:\*\* NetBeans IDE 8.2

\- \*\*Server:\*\* GlassFish Server 4.1.1

\- \*\*Icons \& Fonts:\*\* FontAwesome 6.4.0 \& Google Fonts

## Implemented Features
* **Create Profile:** Add new student records (`Student ID`, `Full Name`, `Programme`, `Email`, `Hobbies`, and `Self-Introduction`) through an HTML form and store them in JavaDB.
* **Read / View All Profiles:** Display all saved student records cleanly in a responsive JSTL-powered HTML table.
* **Option A – Search Profile:** Search student records dynamically by **Student ID** or **Full Name** (case-insensitive partial matching).
* **Option B – Edit / Update Profile:** Modify existing student details via a dedicated `editProfile.jsp` form with instant database updates and confirmation alerts.
* **Option C – Delete Profile:** Remove student records from the database with a JavaScript confirmation prompt and status feedback.
* **Option D – Filter Profiles:** Filter student records dynamically using dropdown lists populated from distinct **Programme** and **Hobbies** values in the database.



\---



\## 🚀 How to Run the Application



Follow these simple steps to run the application on your computer:



1\. \*\*Download / Clone Project:\*\*

&#x20;  - Download this repository as a ZIP file or clone it using Git:

&#x20;    ```bash

&#x20;    git clone \[https://github.com/pejalcoco/CSC584-Individual-Assignment-2.git](https://github.com/pejalcoco/CSC584-Individual-Assignment-2.git)

&#x20;    ```



2\. \*\*Open in NetBeans:\*\*

&#x20;  - Open \*\*NetBeans IDE\*\*.

&#x20;  - Click `File` > `Open Project...` and choose the project folder.



3\. \*\*Check Server Configuration:\*\*

&#x20;  - Right-click on the project name > select `Properties` > click `Run`.

&#x20;  - Make sure \*\*Apache GlassFish Server 4.1.1\*\* is selected as the target server.



4\. \*\*Build and Run:\*\*

&#x20;  - Right-click the project folder and click \*\*Clean and Build\*\*.

&#x20;  - Press the green \*\*Run\*\* button (or press `F6`).



5\. \*\*Open in Browser:\*\*

&#x20;  - After GlassFish Server starts, open your browser and go to:

&#x20;    ```text

&#x20;    http://localhost:8080/CSC584-Individual-Assignment-2/

&#x20;    ```



\---



\## ⚙️ How the Code Works (Simple Flow)

1\. \*\*User Input (`index.html`):\*\* User enters details (Name, Student ID, Programme, Email, Hobbies, Short Intro).

2\. \*\*Backend Processing (`ProfileServlet.java`):\*\* Servlet reads the inputs using `request.getParameter()` and attaches them to `request.setAttribute()`.

3\. \*\*Display Output (`ProfileInfo.jsp`):\*\* Servlet forwards the request to JSP, which displays the user details inside a formatted profile card using JSP expressions (`<%= request.getAttribute(...) %>`).



\---



\## 📸 Output Screenshots



### 1.Form Page 
![Form Page Screenshot](front.png)

### 2.Fill Form Page 
![Form Page Screenshot](fill1.png)

### 3.Student Profile Details 
![Form Page Screenshot](Resultfill.png)

### 4.View All Saved Profile 
![Form Page Screenshot](x1.png)
![Form Page Screenshot](x2.png)

### 5.Search/ Filter Features 
![Form Page Screenshot](Result.Search.Filter2.png)

### 6.Delete Features 
![Form Page Screenshot](D1.png)

### 7.Delete Features 
![Form Page Screenshot](ResultDelete.png)

### 8.Edit Features 
![Form Page Screenshot](Edit1.png)

### 9.Reset Features 
![Form Page Screenshot](Result.Search.Filter2.png)

### 10.Reset Features 
![Form Page Screenshot](ResultReset.png)

### 11.Frequently Asked Questions 
![Form Page Screenshot](open1.png)

### 12.Frequently Asked Questions 
![Result Page Screenshot](ask.png)

### 13.Whatsapp Link 
![Result Page Screenshot](open2.png)

### 14.Whatsapp Link 
![Result Page Screenshot](whatsapps.png)


\*(Note: Replace this image path with your actual output page screenshot)\*

