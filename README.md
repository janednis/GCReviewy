GCReviewy

Project Title
GCReviewy: A Web-Based Study Station for Gordon College Students

Project Overview

GCReviewy is a web-based academic study platform developed exclusively for students of Gordon College. It is designed to help students stay organized, focused, and productive throughout their academic journey. The system provides a centralized digital environment where students can manage their school materials, create and review flashcards, track their study sessions using a Pomodoro timer, and collaborate with their blockmates by sharing resources within their specific course and block section.

The platform eliminates the problem of disorganized school files, scattered study materials, and lack of structured study habits by bringing everything a student needs into one clean and easy-to-use interface.

Problem Being Solved

Gordon College students commonly face the following challenges:

- School files and notes are scattered across different folders, drives, and devices with no organized structure
- There is no dedicated platform where students can create and review flashcards specific to their subjects
- Students struggle to maintain focused study sessions without a structured time management tool
- Sharing study materials with blockmates requires external apps that are not academic-focused
- There is no system that organizes resources specifically by course and block to keep content relevant to each student

GCReviewy addresses all of these problems in one integrated platform.

Objectives

1. To provide a secure login and signup system that identifies each student by their Student ID, course, and block
2. To offer a file management system where students can upload, organize, and share school files categorized by subject
3. To implement a flashcard system where students can create private or public study sets and share them with classmates in the same course and block
4. To integrate a Pomodoro Timer that helps students manage their study time effectively with session tracking and task management
5. To build an admin panel using JavaFX that allows the system administrator to monitor and manage all student accounts, flashcard sets, and uploaded files

Key Features

1. Student Authentication
- Secure sign-up and login using a 9-digit Student ID
- Passwords are encrypted using BCrypt hashing so they are never stored as plain text
- Students are categorized by their Course and Block upon registration
- Session management keeps students logged in during their study session

2. Dashboard
- Personalized welcome banner showing the student's name, course, and block
- Profile card displaying student information
- Subject list dynamically loaded based on the student's specific course
- Quick overview statistics

3. File Manager
- Students can upload PDF, Word, PowerPoint, Excel, and image files
- Files are organized by subject folders based on the student's course
- Each file can be set to Private (visible only to the owner) or Public (visible to all blockmates in the same course and block)
- Students can open, download, and delete their own files
- Public files from classmates in the same block are automatically visible

4. Flashcard System
- Students can create flashcard sets with question and answer pairs
- Each set is linked to a specific subject
- Sets can be toggled between Private and Public visibility
- Public flashcard sets are automatically shared with all students in the same course and block
- Students can study any visible set using an interactive flip-card study mode
- Full CRUD operations: Create, Read, Update, Delete flashcard sets and individual cards

5. Pomodoro Timer
- Classic Pomodoro technique: 25 minutes focus, 5 minutes short break, 15 minutes long break
- Animated ring countdown timer with visual session tracking dots
- Auto-switches between focus and break modes after each session
- Study task list connected to the database so tasks persist across logins
- Progress tracking showing sessions completed, tasks done, and total study time for the day
- Session data is saved to the database for historical tracking

6. Dynamic Course-Based Subject System
- Subjects are not hardcoded but stored in the database and fetched based on the logged-in student's course
- Each course (BSCS, BSIT, BSEMC DAT, BSEMC GD) has its own unique set of subjects
- Subject folders, file uploads, and flashcard categories automatically reflect the correct subjects for each student

7. Admin Panel (JavaFX Desktop Application)
- Separate desktop application built with JavaFX connected to the same MySQL database
- Admin login with username and password
- Overview dashboard showing total students, flashcard sets, and uploaded files
- Student management: view all registered students, search by name, ID, course, or block, and delete accounts
- Flashcard management: view all flashcard sets across all students with visibility status
- File management: view all uploaded files with owner and subject information
- All data changes in the admin panel reflect immediately on the student portal because both use the same database

Technologies Used

HTML — Structure of the web pages
CSS — Styling and visual design
JavaScript — Frontend logic, fetch API calls, dynamic rendering
PHP — Backend server-side logic and API endpoints
MySQL — Database for storing all student data
XAMPP — Local server environment running Apache and MySQL
phpMyAdmin — Visual database management tool
JavaFX — Admin panel desktop application
JDBC — Java database connectivity for the admin panel
NetBeans — Java IDE used for the admin panel

System Architecture

Student (Browser)
       │
       │  HTTP Requests via JavaScript fetch()
       ▼
Apache Web Server (XAMPP)
       │
       │  PHP processes requests
       ▼
PHP API Files
  ├── auth.php       → signup, login
  ├── files.php      → file upload, delete, visibility
  ├── flashcards.php → flashcard CRUD and sharing
  ├── data.php       → tasks, pomodoro sessions, stats
  ├── subjects.php   → dynamic subjects per course
  └── db.php         → database connection
       │
       │  SQL Queries
       ▼
MySQL Database (gcreviewy)
  ├── users
  ├── subjects
  ├── flashcard_sets
  ├── flashcards
  ├── files
  ├── tasks
  ├── sessions_log
  └── admins
       ▲
       │  JDBC Connection
JavaFX Admin Panel (NetBeans)
  ├── Main.java
  ├── DBConnection.java
  ├── AdminService.java
  ├── AdminLoginController.java
  └── AdminDashboardController.java

Database Tables

users — Stores all student accounts with ID, name, course, block, and hashed password
subjects — Stores all subjects linked to their respective course
flashcard_sets — Stores each flashcard set with title, subject, owner, and visibility
flashcards — Stores individual question-answer cards belonging to a set
files — Stores uploaded file records with path, subject, and visibility
tasks — Stores Pomodoro task list items per student
sessions_log — Records completed Pomodoro focus sessions with timestamps
admins — Stores admin credentials for the JavaFX admin panel

How the Sharing System Works

The core sharing mechanism is based on Course and Block matching. When a student sets a flashcard or file to Public, the system does not show it to everyone — it only shows it to students who have the exact same course AND the exact same block. This is enforced at the database level using a SQL query that checks both conditions simultaneously. This ensures that a BSCS Block A student only sees content from other BSCS Block A students, keeping resources relevant and private from other sections.

Target Users

Primary Users: Students of Gordon College organized by their Course and Block
Secondary Users: System Administrator who manages the platform through the JavaFX Admin Panel

Scope and Limitations

In scope:
- Web-based student portal accessible via localhost through XAMPP
- JavaFX admin desktop application
- File upload, flashcard creation, Pomodoro timer, and course-based subject organization
- Block-level sharing of public resources

Out of scope:
- Mobile application
- Cloud hosting or public internet deployment
- Real-time messaging between students
- Automated grading or quiz features

Conclusion

GCReviewy is a complete academic study management system tailored specifically to the needs of Gordon College students. By combining file management, flashcard review, time tracking, and a dynamic course-based subject system into one platform, it provides a structured and focused digital study environment. The addition of a JavaFX admin panel ensures that the system can be properly monitored and managed. All components — the web frontend, PHP backend, MySQL database, and Java admin panel — are fully integrated and work together through a shared database to deliver a seamless and functional academic tool.
