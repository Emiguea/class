-- 虚拟课程辅导系统数据库初始化脚本

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    name TEXT NOT NULL,
    email TEXT,
    role TEXT NOT NULL, -- 'teacher', 'student'
    is_muted INTEGER DEFAULT 0, -- 0: 未禁言, 1: 已禁言
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- 课程表
CREATE TABLE IF NOT EXISTS courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    description TEXT,
    teacher_id INTEGER NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id)
);

-- 学生选课表
CREATE TABLE IF NOT EXISTS student_courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

-- 课程资源表
CREATE TABLE IF NOT EXISTS resources (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    description TEXT,
    file_name TEXT NOT NULL,
    file_path TEXT NOT NULL,
    file_size INTEGER,
    course_id INTEGER NOT NULL,
    teacher_id INTEGER NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (teacher_id) REFERENCES users(id)
);

-- 讨论帖表
CREATE TABLE IF NOT EXISTS posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    course_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    is_blocked INTEGER DEFAULT 0, -- 0: 正常, 1: 已屏蔽
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (author_id) REFERENCES users(id)
);

-- 回帖表
CREATE TABLE IF NOT EXISTS replies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content TEXT NOT NULL,
    post_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    is_blocked INTEGER DEFAULT 0, -- 0: 正常, 1: 已屏蔽
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id),
    FOREIGN KEY (author_id) REFERENCES users(id)
);

-- 站内消息表
CREATE TABLE IF NOT EXISTS messages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    subject TEXT NOT NULL,
    content TEXT NOT NULL,
    sender_id INTEGER NOT NULL,
    receiver_id INTEGER NOT NULL,
    is_read INTEGER DEFAULT 0, -- 0: 未读, 1: 已读
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(id),
    FOREIGN KEY (receiver_id) REFERENCES users(id)
);

-- 插入初始数据 - 教师用户 (密码: 123456, 已加密)
INSERT OR IGNORE INTO users (username, password, name, email, role) 
VALUES ('teacher1', 'e10adc3949ba59abbe56e057f20f883e', '张老师', 'zhang@school.edu', 'teacher');

INSERT OR IGNORE INTO users (username, password, name, email, role) 
VALUES ('teacher2', 'e10adc3949ba59abbe56e057f20f883e', '李老师', 'li@school.edu', 'teacher');

-- 插入初始数据 - 学生用户
INSERT OR IGNORE INTO users (username, password, name, email, role) 
VALUES ('student1', 'e10adc3949ba59abbe56e057f20f883e', '王小明', 'wang@student.edu', 'student');

INSERT OR IGNORE INTO users (username, password, name, email, role) 
VALUES ('student2', 'e10adc3949ba59abbe56e057f20f883e', '李小红', 'li@student.edu', 'student');

INSERT OR IGNORE INTO users (username, password, name, email, role) 
VALUES ('student3', 'e10adc3949ba59abbe56e057f20f883e', '赵小刚', 'zhao@student.edu', 'student');

-- 插入初始课程
INSERT OR IGNORE INTO courses (name, description, teacher_id) 
VALUES ('Java编程基础', '学习Java编程语言的基础知识，包括语法、面向对象编程等', 1);

INSERT OR IGNORE INTO courses (name, description, teacher_id) 
VALUES ('Web开发技术', '学习Web开发技术，包括HTML、CSS、JavaScript、Servlet、JSP等', 2);

INSERT OR IGNORE INTO courses (name, description, teacher_id) 
VALUES ('数据库原理', '学习数据库原理与应用，包括SQL、数据库设计、JDBC等', 1);

-- 插入学生选课数据
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (3, 1);
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (3, 2);
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (4, 1);
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (4, 3);
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (5, 2);
INSERT OR IGNORE INTO student_courses (student_id, course_id) VALUES (5, 3);

-- 插入示例讨论帖
INSERT OR IGNORE INTO posts (title, content, course_id, author_id) 
VALUES ('Java中的main方法', '请问Java中的main方法为什么必须是public static void？', 1, 3);

INSERT OR IGNORE INTO posts (title, content, course_id, author_id) 
VALUES ('JSP和Servlet的区别', '请问JSP和Servlet有什么区别？什么时候应该用哪个？', 2, 4);

-- 插入示例回帖
INSERT OR IGNORE INTO replies (content, post_id, author_id) 
VALUES ('main方法需要public因为JVM需要从外部调用它，static是因为不需要创建对象就能调用，void是因为不需要返回值。', 1, 1);

INSERT OR IGNORE INTO replies (content, post_id, author_id) 
VALUES ('JSP本质上就是Servlet，JSP会被容器编译成Servlet执行。JSP更适合做展示层，Servlet更适合做控制层。', 2, 2);
