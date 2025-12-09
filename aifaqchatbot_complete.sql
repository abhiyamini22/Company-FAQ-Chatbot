-- AI FAQ Chatbot Database Schema
-- This SQL file contains the complete schema and initial data for the AI FAQ Chatbot application

-- Create the database
CREATE DATABASE IF NOT EXISTS aifaqchatbot;
USE aifaqchatbot;

-- Users table
CREATE TABLE IF NOT EXISTS users (
  id VARCHAR(255) PRIMARY KEY DEFAULT (UUID()),
  username TEXT NOT NULL,
  password TEXT NOT NULL,
  email TEXT NOT NULL,
  name TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'employee',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users((LEFT(email, 255)));
CREATE INDEX idx_users_username ON users((LEFT(username, 255)));

-- Conversations table
CREATE TABLE IF NOT EXISTS conversations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id VARCHAR(255) NOT NULL,
  title TEXT NOT NULL DEFAULT 'New Conversation',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create index for better performance
CREATE INDEX idx_conversations_user_id ON conversations(user_id);

-- Messages table
CREATE TABLE IF NOT EXISTS messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  conversation_id INT NOT NULL,
  content TEXT NOT NULL,
  sender TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create index for better performance
CREATE INDEX idx_messages_conversation_id ON messages(conversation_id);

-- FAQs table
CREATE TABLE IF NOT EXISTS faqs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question TEXT NOT NULL,
  answer TEXT NOT NULL,
  category TEXT NOT NULL,
  view_count INT NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create indexes for better performance
CREATE INDEX idx_faqs_category ON faqs((LEFT(category, 255)));
CREATE INDEX idx_faqs_view_count ON faqs(view_count);

-- Insert sample FAQs
INSERT IGNORE INTO faqs (question, answer, category) VALUES
('How many vacation days do I have?', 'Full-time employees receive 15 vacation days per year. Your current balance can be viewed in your employee dashboard. Days accrue monthly at a rate of 1.25 days per month.', 'Leave & Time Off'),
('What is the remote work policy?', 'Our hybrid work policy allows employees to work remotely up to 3 days per week. You must coordinate with your manager and team to ensure adequate office coverage. Core collaboration days are Tuesday and Thursday.', 'Workplace Policies'),
('How do I submit a dental claim?', 'To submit a dental claim: 1) Log into your benefits portal at benefits.company.com, 2) Navigate to ''Submit Claim'', 3) Upload your itemized receipt and Explanation of Benefits (EOB), 4) Claims are typically processed within 10 business days.', 'Benefits'),
('When are performance reviews conducted?', 'Performance reviews are conducted quarterly. The schedule is: Q1 (April), Q2 (July), Q3 (October), and Q4 (January). You''ll receive a calendar invitation 2 weeks before your scheduled review.', 'Performance'),
('What health insurance plans are available?', 'We offer three health insurance tiers through Blue Cross: Basic (no premium), Plus ($50/month), and Premium ($100/month). All plans include dental and vision coverage. Open enrollment is in November.', 'Benefits'),
('How do I request parental leave?', 'We offer 12 weeks of paid parental leave. Submit your request through the HR portal at least 30 days before your expected leave date. You''ll need to provide documentation from your healthcare provider.', 'Leave & Time Off'),
('What is the 401(k) matching policy?', 'The company matches 100% of your contributions up to 6% of your salary. You''re eligible to participate after 90 days of employment. Matching contributions vest immediately.', 'Benefits'),
('How do I report a workplace safety concern?', 'Safety concerns can be reported to your manager, HR, or anonymously through our ethics hotline at 1-800-SAFE-NOW. All reports are investigated promptly and confidentially.', 'Workplace Policies');

-- Sample user for testing (password is "password" hashed with bcrypt)
INSERT IGNORE INTO users (id, username, password, email, name, role) VALUES
('user-123', 'testuser', '$2a$10$8K1p/a0dhrxiowP.dnkgNORTWgdEDHn5L2/xjpEWuC.QQv4rKO9jO', 'test@example.com', 'Test User', 'employee');

-- Sample conversation and messages for testing
INSERT IGNORE INTO conversations (id, user_id, title) VALUES
(1, 'user-123', 'Sample Conversation');

INSERT IGNORE INTO messages (id, conversation_id, content, sender) VALUES
(1, 1, 'Hello, I have a question about my benefits', 'user'),
(2, 1, 'Sure, I can help with that. What would you like to know about your benefits?', 'ai');

COMMIT;