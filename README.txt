# GCReviewy – Setup Guide

## Files in this folder
```
gcreviewy/
├── index.html       ← Main website (open this in browser)
├── db.php           ← Database connection config
├── auth.php         ← Sign up / Log in API
├── flashcards.php   ← Flashcard CRUD API
├── files.php        ← File upload/download API
├── data.php         ← Tasks & session logging API
└── uploads/         ← (auto-created) Uploaded files stored here
```

## Step-by-Step Setup

### 1. Install & Start XAMPP
- Download from https://www.apachefriends.org
- Install to C:\xampp
- Open XAMPP Control Panel → Start Apache + MySQL

### 2. Create the Database
- Open: http://localhost/phpmyadmin
- Click "New" → name it `gcreviewy` → Create
- Click the SQL tab → paste the SQL below → click Go

```sql
CREATE TABLE users (
  id VARCHAR(9) PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  course VARCHAR(50),
  year_level VARCHAR(20),
  block VARCHAR(10),
  password VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE flashcard_sets (
  id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id VARCHAR(9),
  owner_name VARCHAR(200),
  title VARCHAR(255),
  subject_code VARCHAR(20),
  visibility ENUM('private','public') DEFAULT 'private',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (owner_id) REFERENCES users(id)
);

CREATE TABLE flashcards (
  id INT AUTO_INCREMENT PRIMARY KEY,
  set_id INT,
  question TEXT,
  answer TEXT,
  card_order INT DEFAULT 0,
  FOREIGN KEY (set_id) REFERENCES flashcard_sets(id) ON DELETE CASCADE
);

CREATE TABLE files (
  id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id VARCHAR(9),
  subject_code VARCHAR(20),
  file_name VARCHAR(255),
  file_size VARCHAR(50),
  file_type VARCHAR(50),
  upload_path VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (owner_id) REFERENCES users(id)
);

CREATE TABLE tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id VARCHAR(9),
  task_text VARCHAR(500),
  is_done TINYINT(1) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (owner_id) REFERENCES users(id)
);

CREATE TABLE sessions_log (
  id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id VARCHAR(9),
  session_type VARCHAR(20) DEFAULT 'focus',
  study_mins INT DEFAULT 25,
  logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (owner_id) REFERENCES users(id)
);
```

### 3. Put Files in the Right Place
- Copy this entire `gcreviewy` folder to: `C:\xampp\htdocs\gcreviewy\`

### 4. Open the Website
- Go to: http://localhost/gcreviewy
- Sign up with your student account
- Log in and start studying!

## How Public Flashcards Work
- When you create a flashcard set and set it to 🌐 Public, it becomes visible to ALL students with the same Course + Block.
- Example: Both BSCS Block A students will see each other's public sets.
- Click the privacy badge on your own set to toggle between Private/Public anytime.
