CREATE TABLE User (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    department INT,
    role_id INT,
    `status` INT,
    fullname VARCHAR(100),
    phone_number VARCHAR(20),
    dob DATE,
    address VARCHAR(255),
    gender INT,
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT, 
    modified_by INT 
);

CREATE TABLE Candidate (
    candidate_id INT PRIMARY KEY,
    email VARCHAR(100),
    `name` VARCHAR(100),
    phone_number VARCHAR(20),
    dob DATE,
    address VARCHAR(255),
    gender INT,
    `cv` TEXT,
    YOE INT,
    highest_level INT,
    skill VARCHAR(255),
    `status` INT,
    recruiter_id INT,
    note VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT, 
    modified_by INT 
);

CREATE TABLE Job (
    job_id INT PRIMARY KEY,
    title VARCHAR(100),
    `description` TEXT,
    salary_from DECIMAL(10, 2),
    salary_to DECIMAL(10, 2),
    start_date DATE,
    end_date DATE,
    levels INT,
    benefits INT,
    skill TEXT,
    `status` INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT, 
    modified_by INT 
);

CREATE TABLE Interview (
    interview_id INT PRIMARY KEY,
    interview_title VARCHAR(100),
    schedule_time DATETIME,
    creator_id INT,
    job_id INT,
    candidate_id INT,
    meeting_id TEXT,
    note TEXT,
    `status` INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT, 
    modified_by INT 
);

CREATE TABLE Offer (
    offer_id INT PRIMARY KEY,
    `status` INT,
    manager_id INT,
    interview_id INT,
    contract_type INT,
    department INT,
    due_date DATE,
    basic_salary DECIMAL(10, 2),
    note TEXT,
    contract_from DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT, 
    modified_by INT 
);

CREATE TABLE Job_Application (
    application_id INT PRIMARY KEY,
    candidate_id INT,
    job_id INT,
    `status` INT
);

CREATE TABLE Interview_Participant (
    interview_id INT,
    interviewer_id INT,
    PRIMARY KEY (interview_id, interviewer_id)
);

-- (user,job,candidate - interview)
ALTER TABLE Interview
ADD CONSTRAINT fk_creator
FOREIGN KEY (created_by) REFERENCES User(user_id),
ADD CONSTRAINT fk_job
FOREIGN KEY (job_id) REFERENCES Job(job_id),
ADD CONSTRAINT fk_candidate
FOREIGN KEY (candidate_id) REFERENCES Candidate(candidate_id);

-- (Interview - Participant)
ALTER TABLE Interview_Participant
ADD CONSTRAINT fk_interview
FOREIGN KEY (interview_id) REFERENCES Interview(interview_id),
ADD CONSTRAINT fk_interviewer
FOREIGN KEY (interviewer_id) REFERENCES User(user_id);


-- (candidate - user)
ALTER TABLE Candidate
ADD CONSTRAINT fk_recruiter
FOREIGN KEY (recruiter_id) REFERENCES User(user_id);


-- (Interview,User - offer)
ALTER TABLE Offer
ADD CONSTRAINT FK_Offer_User_Manager
FOREIGN KEY (manager_id) REFERENCES User(user_id)
ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE Offer
ADD CONSTRAINT FK_Offer_Interview
FOREIGN KEY (interview_id) REFERENCES Interview(interview_id)
ON DELETE CASCADE ON UPDATE CASCADE;


-- (Job - Candidate)
ALTER TABLE Job_Application
ADD CONSTRAINT fk_candidate_id
FOREIGN KEY (candidate_id) 
REFERENCES Candidate(candidate_id)
ON DELETE CASCADE;
ALTER TABLE Job_Application
ADD CONSTRAINT fk_job_id
FOREIGN KEY (job_id) 
REFERENCES Job(job_id)
ON DELETE CASCADE;


CREATE TABLE `Master` (
	Master_id INT primary key auto_increment,
    Category varchar(50) NOT NULL,
    Content varchar(255) NOT NULL
);
