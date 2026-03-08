CREATE TABLE `users` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `username` varchar(50) NOT NULL,
    `password` varchar(255) NOT NULL,
    `role` enum('admin','user') NOT NULL DEFAULT 'user',
    `student_id` varchar(20) NULL,
    `first_name` varchar(100) NULL,
    `last_name` varchar(100) NULL,
    `profile_image` varchar(255) DEFAULT 'default.jpg',
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `username` (`username`)
);

CREATE TABLE `categories` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `name` varchar(100) NOT NULL,
    `description` text NULL,
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
);

CREATE TABLE `equipment` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `name` varchar(255) NOT NULL,
    `description` text NULL,
    `quantity` int(11) NOT NULL DEFAULT 0,
    `category_id` int(11) NOT NULL,
    `image` varchar(255) DEFAULT 'default.jpg',
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
);

CREATE TABLE `borrowings` (
    `id` int(11) NOT NULL AUTO_INCREMENT,
    `user_id` int(11) NOT NULL,
    `equipment_id` int(11) NOT NULL,
    `quantity` int(11) NOT NULL,
    `borrow_date` date NOT NULL,
    `return_date` date NULL,
    `status` enum('borrowed','returned') NOT NULL DEFAULT 'borrowed',
    `approval_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
    `approved_by` int(11) NULL,
    `approved_at` timestamp NULL,
    `rejection_reason` text NULL,
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
    FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`id`)
);

-- Default admin user: username 'admin', password 'admin123'
-- Hash for 'admin123' used is $2y$10$B5PDBz2/t4.3b7B92S3u2Oof.H9mPXZi.N0zP904U54U5Y5D.P/x. (Assuming default password_hash generated value, wait, let me use a PHP command line to generate hash)
