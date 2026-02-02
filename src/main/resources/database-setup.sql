-- Database Setup Script for Shipment Processing System
-- This script creates the necessary database and table structure

-- Create Database
CREATE DATABASE IF NOT EXISTS logistics_db;
USE logistics_db;

-- Create Shipments Table
CREATE TABLE IF NOT EXISTS shipments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id VARCHAR(50) NOT NULL UNIQUE,
    customer_name VARCHAR(255) NOT NULL,
    destination VARCHAR(255) NOT NULL,
    weight DECIMAL(10,2) NOT NULL,
    shipment_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_by VARCHAR(100),
    INDEX idx_shipment_id (shipment_id),
    INDEX idx_shipment_date (shipment_date),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Audit Log Table (Best Practice)
CREATE TABLE IF NOT EXISTS shipment_audit_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id VARCHAR(50) NOT NULL,
    action VARCHAR(50) NOT NULL,
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_shipment_id (shipment_id),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample Query to View Data
-- SELECT * FROM shipments ORDER BY created_at DESC LIMIT 10;

-- Sample Query to Check Statistics
-- SELECT status, COUNT(*) as count, SUM(weight) as total_weight 
-- FROM shipments 
-- GROUP BY status;
