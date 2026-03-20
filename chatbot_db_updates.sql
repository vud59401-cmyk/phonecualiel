-- Bảng lưu tài liệu kiến thức
CREATE TABLE knowledges (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(500) NOT NULL,
  content LONGTEXT NOT NULL,
  category VARCHAR(255) DEFAULT 'general',
  file_type VARCHAR(50),          -- 'pdf', 'txt', 'docx', 'text'
  file_name VARCHAR(255),
  status ENUM('processing','completed','error') DEFAULT 'processing',
  chunk_count INT DEFAULT 0,
  createdAt DATETIME NOT NULL,
  updatedAt DATETIME NOT NULL
) ENGINE=InnoDB;

-- Bảng lưu các chunk đã embedding
CREATE TABLE knowledge_chunks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  knowledge_id INT NOT NULL,
  chunk_text TEXT NOT NULL,
  chunk_index INT NOT NULL,        -- Thứ tự chunk
  vector_id VARCHAR(255) NOT NULL, -- ID trong ChromaDB
  createdAt DATETIME NOT NULL,
  updatedAt DATETIME NOT NULL,
  CONSTRAINT fk_chunks_knowledge
    FOREIGN KEY (knowledge_id) REFERENCES knowledges(id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Bảng lưu lịch sử chat
CREATE TABLE chat_histories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  session_id VARCHAR(255) NOT NULL, -- Phiên chat
  user_question TEXT NOT NULL,
  bot_answer TEXT NOT NULL,
  sources JSON,                     -- Nguồn tài liệu tham khảo
  response_time INT,                -- Thời gian xử lý (ms)
  createdAt DATETIME NOT NULL,
  updatedAt DATETIME NOT NULL
) ENGINE=InnoDB;

-- Bảng cấu hình chatbot
CREATE TABLE chatbot_configs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  createdAt DATETIME NOT NULL,
  updatedAt DATETIME NOT NULL
) ENGINE=InnoDB;
