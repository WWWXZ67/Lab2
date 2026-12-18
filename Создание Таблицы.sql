-- 1. Создание таблицы Группы
CREATE TABLE groups (
    group_number VARCHAR(10) PRIMARY KEY,
    course INT NOT NULL,              
    is_paid BOOLEAN NOT NULL,         
    faculty_code INT
);

-- Создфние таблицы Студенты
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    address TEXT,
    phone VARCHAR(20),
    group_number VARCHAR(10) REFERENCES groups(group_number) ON DELETE CASCADE
);

-- таблица Группы (10 групп)
INSERT INTO groups (group_number, course, is_paid, faculty_code) VALUES
('ИС-21', 1, FALSE, 1), 
('ИС-22', 2, FALSE, 1), 
('ИС-23', 1, TRUE, 1),  
('ПИ-21', 1, FALSE, 2),
('ПИ-22', 2, FALSE, 2),
('ПИ-23', 1, TRUE, 2),  
('ЭК-21', 1, FALSE, 3),
('ЭК-22', 2, FALSE, 3),
('ЮР-21', 1, TRUE, 4),  
('ЮР-22', 2, FALSE, 4);

-- таблица Студенты (10 студентов с разными условиями)
INSERT INTO students (last_name, first_name, birth_date, address, phone, group_number) VALUES
('Иванов', 'Иван', '2003-05-12', 'Москва, ул. Ленина, 1', '+79001112233', 'ИС-21'),
('Петров', 'Пётр', '2006-06-15', 'Тверь, ул. Мира, 2', '+79002223344', 'ИС-23'),   
('Сидоров', 'Семён', '2002-11-01', 'Москва, ул. Гагарина, 3', '+79003334455', 'ПИ-23'), 
('Кузнецов', 'Кирилл', '2007-02-20', NULL, '+79004445566', 'ИС-21'),                 
('Смирнов', 'Сергей', '2001-09-10', 'Москва, ул. Чехова, 5', NULL, 'ПИ-21'),        
('Волков', 'Владимир', '2003-01-05', 'Тула, ул. Толстого, 6', '+79006667788', 'ИС-22'),
('Морозов', 'Максим', '2004-12-12', 'Москва, ул. Некрасова, 7', NULL, 'ПИ-23'),     
('Новиков', 'Никита', '2005-03-18', NULL, '+79008889900', 'ЭК-21'),                  
('Фёдоров', 'Фёдор', '2003-07-07', 'Калуга, ул. Тургенева, 9', '+79009990011', 'ЮР-21'),
('Егоров', 'Егор', '2000-08-08', 'Москва, ул. Бунина, 10', NULL, 'ЮР-21');          
