-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jul 17, 2025 at 11:39 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `training_indiaivf`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us_generals`
--

DROP TABLE IF EXISTS `about_us_generals`;
CREATE TABLE IF NOT EXISTS `about_us_generals` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `gallery_area_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gallery_area_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `gallery_third_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gallery_second_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gallery_first_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `our_history_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `our_history_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `upgrade_skill_logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upgrade_skill_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upgrade_skill_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `upgrade_skill_button_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_member_logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_member_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_member_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `instructor_support_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instructor_support_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_us_generals`
--

INSERT INTO `about_us_generals` (`id`, `gallery_area_title`, `gallery_area_subtitle`, `gallery_third_image`, `gallery_second_image`, `gallery_first_image`, `our_history_title`, `our_history_subtitle`, `upgrade_skill_logo`, `upgrade_skill_title`, `upgrade_skill_subtitle`, `upgrade_skill_button_name`, `team_member_logo`, `team_member_title`, `team_member_subtitle`, `instructor_support_title`, `instructor_support_subtitle`, `created_at`, `updated_at`) VALUES
(1, 'Mere Tranquil Existence, That I Neglect My Talents Should', 'Possession Of My Entire Soul, Like These Sweet Mornings Of Spring Which I Enjoy With My Whole Heart. I Am Alone, And Charm Of Existence In This Spot, Which Was Created For The Bliss Of Souls Like Mine. I Am So Happy, My Dear Friend, So Absorbed In The Exquisite Sense Of Mere Tranquil Existence', 'uploads_demo/gallery/3.jpg', 'uploads_demo/gallery/2.jpg', 'uploads_demo/gallery/1.jpg', 'Our History', 'Possession Of My Entire Soul, Like These Sweet Mornings Of Spring Which I Enjoy With My Whole Heart. I Am Alone, And Charm Of Existence In This Spot Which', 'uploads_demo/about_us_general/upgrade.jpg', 'Upgrade Your Skills Today For Upgrading Your Life.', 'Noticed by me when I hear the buzz of the little world among the stalks, and grow familiar with the countless indescribable forms of the insects and flies, then I feel the presence stalks, and grow familiar with the countless', 'Find Your Course', 'uploads_demo/about_us_general/team-members-heading-img.png', 'Our Passionate Team Members', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', 'Quality Course, Instructor And Support', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `affiliate_history`
--

DROP TABLE IF EXISTS `affiliate_history`;
CREATE TABLE IF NOT EXISTS `affiliate_history` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `hash` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `buyer_id` bigint NOT NULL,
  `order_id` bigint NOT NULL,
  `order_item_id` bigint NOT NULL,
  `course_id` bigint DEFAULT NULL,
  `bundle_id` bigint DEFAULT NULL,
  `consultation_slot_id` bigint DEFAULT NULL,
  `actual_price` decimal(8,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(8,2) NOT NULL DEFAULT '0.00',
  `commission` decimal(8,2) NOT NULL DEFAULT '0.00',
  `commission_percentage` decimal(8,2) NOT NULL DEFAULT '0.00',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=due,1=paid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `affiliate_history_hash_unique` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `affiliate_request`
--

DROP TABLE IF EXISTS `affiliate_request`;
CREATE TABLE IF NOT EXISTS `affiliate_request` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comments` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `letter` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `affiliate_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `answers`
--

DROP TABLE IF EXISTS `answers`;
CREATE TABLE IF NOT EXISTS `answers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `exam_id` bigint NOT NULL,
  `question_id` bigint NOT NULL,
  `question_option_id` bigint NOT NULL,
  `take_exam_id` bigint NOT NULL,
  `multiple_choice_answer` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_correct` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'yes, no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `answers`
--

INSERT INTO `answers` (`id`, `user_id`, `exam_id`, `question_id`, `question_option_id`, `take_exam_id`, `multiple_choice_answer`, `is_correct`, `created_at`, `updated_at`) VALUES
(6, 72, 14, 23, 63, 9, NULL, 'no', '2025-01-21 05:49:50', '2025-01-21 05:49:50'),
(7, 72, 14, 24, 68, 9, NULL, 'yes', '2025-01-21 05:50:07', '2025-01-21 05:50:07'),
(8, 72, 14, 25, 74, 9, NULL, 'yes', '2025-01-21 05:50:22', '2025-01-21 05:50:22'),
(9, 72, 14, 26, 78, 9, NULL, 'yes', '2025-01-21 05:50:42', '2025-01-21 05:50:42');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
CREATE TABLE IF NOT EXISTS `assignments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `marks` int DEFAULT NULL,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 2=deactivated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assignments_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignment_files`
--

DROP TABLE IF EXISTS `assignment_files`;
CREATE TABLE IF NOT EXISTS `assignment_files` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint UNSIGNED DEFAULT NULL,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignment_submits`
--

DROP TABLE IF EXISTS `assignment_submits`;
CREATE TABLE IF NOT EXISTS `assignment_submits` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `assignment_id` bigint UNSIGNED DEFAULT NULL,
  `marks` double(8,2) DEFAULT NULL,
  `notes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assignment_submits_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

DROP TABLE IF EXISTS `banks`;
CREATE TABLE IF NOT EXISTS `banks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=active,0=inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `beneficiaries`
--

DROP TABLE IF EXISTS `beneficiaries`;
CREATE TABLE IF NOT EXISTS `beneficiaries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `beneficiary_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` tinyint NOT NULL,
  `card_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_holder_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_month` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_year` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_routing_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paypal_email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `beneficiaries_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
CREATE TABLE IF NOT EXISTS `blogs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '1=published, 0=unpublished',
  `blog_category_id` bigint UNSIGNED DEFAULT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blogs_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `uuid`, `user_id`, `title`, `slug`, `details`, `image`, `status`, `blog_category_id`, `meta_title`, `meta_description`, `meta_keywords`, `og_image`, `created_at`, `updated_at`) VALUES
(1, '40a5dc67-3cd9-4139-8edb-1ba47bd798db', 1, '60 Common C# Interview Questions in 2022: Ace Your Next Interview', '60-common-c-interview-questions-in-2022-ace-your-next-interview', 'Getting hired as a programmer can be a challenge. There’s a lot of talent out there, and there’s a lot of competition. Many employers are wary of “paper programmers”; people who have no programming experience but just a degree. Because of this, they often ask in-depth programming questions during their interview. These questions can be hard to answer if you haven’t properly prepared. In this article, I’ll help you prepare to ace your next interview with these questions related to the C# programming language. At the same time, you might want to practice with some C# projects. These 50 essential C# questions and answers will help you understand the technical concepts of the language. You’ll walk into a meeting with the hiring manager with confidence. As a developer myself, I use these concepts daily.', 'uploads_demo/blog/1.jpg', 1, 1, NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'a869eb40-1962-48bd-aa8b-6fe69e2a750e', 1, 'PostgreSQL vs. MySQL: Which SQL Platform Should You Use?', 'postgresql-vs-mysql-which-sql-platform-should-you-use', 'MySQL and PostgreSQL are both leading database technologies built on a foundation of SQL: Structured Query Language. SQL forms the basis of how to create, access, update, and otherwise interact with data stored in a relational database. While MySQL has been the most popular platform for many years, PostgreSQL is another major contender. Many database administrators and developers will know both technologies, which are much more similar than they are different. You can learn more about the history of SQL and how the various “flavors” came to be by watching this brief video: Depending on what you’re trying to create, the data you’re trying to manage, and your own background as a programmer or analyst, you may find one language preferable over the other. But in terms of popularity and marketability, both are widely used, with MySQL maintaining the advantage here. Compared to PostgreSQL, MySQL has the largest market share and, therefore, the most job opportunities. Here’s what you need to know about MySQL vs. PostgreSQL — the differences, benefits, and disadvantages — as well as some basic information about SQL and database platforms.', 'uploads_demo/blog/2.jpg', 1, 2, NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, '78eb086d-192e-4f77-9b3e-25cf9e4d50be', 1, 'Java vs. Python: Which Is the Best Programming Language for You?', 'java-vs-python-which-is-the-best-programming-language-for-you', 'Java and Python are both excellent choices for a beginning programmer. You really can’t go wrong by choosing either one. Here are some things these languages have in common. Both are popular and in high demand.Both are open source and don’t require a paid license to use for developers.  In the case of Java, if you use the official Oracle Java version, there may be a fee for commercial use payable by your customer/employer when deploying your Java application.  However, there are free runtime versions available from multiple vendors as well. You can get started coding in either language today as long as you have an internet connection to download the installation files and a computer that runs Windows, OS X, or Linux.The two languages do have their differences, and developers sometimes prefer one or the other for various reasons. Below is a discussion of those reasons, with hopefully enough information to help you decide which language is the one for you.', 'uploads_demo/blog/3.jpg', 1, 1, NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'ba833949-5b33-4fab-b72b-dcd78e2dd340', 1, 'Learn Coding in Scratch with a Cool Game Idea', 'learn-coding-in-scratch-with-a-cool-game-idea', 'A few years ago, the creation of programs and applications was aimed at only a few people with specialized knowledge. Lately, though, programming for beginners has been possible, thanks to software that has been developed, such as Scratch. In this article, you will see how to create your own game in an easy and fun way.\r\nWhy start Scratch Coding?\r\nThe rate at which jobs in the IT sector are growing is almost twice as high as in other industries, and this is only an indication of work in future new technologies. Researchers estimate that “the digital economy is worth $11.5 trillion globally, equivalent to 15.5 percent of global GDP and has grown two and a half times faster than global GDP over the past 15 years.”\r\nIn a few years, programming knowledge will be fully integrated into educational programs for every age. Using coding concepts, it’s possible to design projects that utilize very similar guidelines and rubrics for a digital project, thereby giving students the opportunity to learn about their topic and sharpen their coding skills at the same time. Future human resources, generations Y and Z, will have at their core the digital skills needed to program.', 'uploads_demo/blog/2.jpg', 1, 1, NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

DROP TABLE IF EXISTS `blog_categories`;
CREATE TABLE IF NOT EXISTS `blog_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '1=active, 0=deactivated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_categories_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `uuid`, `name`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, '28828707-9415-4068-adef-12641516486a', 'Development', 'development', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'ebe375f1-0a4a-4b3a-bf56-028824c9507f', 'IT & Software', 'it-software', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, '61efe125-6f32-4c7a-b6fe-061a3df3dbd2', 'Data Science', 'data-science', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, '890e77d8-0b8a-4073-9e91-c24d675e1d39', 'Soft Skills', 'soft-skills', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, '911dcac5-1200-4fc4-94f2-2caea6251453', 'Business', 'business', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'ad757f0e-a7db-4a60-8efb-0858880690c8', 'Marketing', 'marketing', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'e0637550-8560-4e2d-b4c4-fddc8b7bf1a6', 'Design', 'design', 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `blog_comments`
--

DROP TABLE IF EXISTS `blog_comments`;
CREATE TABLE IF NOT EXISTS `blog_comments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `blog_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 2=deactivate',
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_comments`
--

INSERT INTO `blog_comments` (`id`, `blog_id`, `user_id`, `name`, `email`, `comment`, `status`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Administration', 'admin@gmail.com', 'testing', 1, NULL, '2025-03-30 07:39:49', '2025-03-30 07:39:49');

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

DROP TABLE IF EXISTS `blog_tags`;
CREATE TABLE IF NOT EXISTS `blog_tags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `blog_id` bigint UNSIGNED DEFAULT NULL,
  `tag_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_histories`
--

DROP TABLE IF EXISTS `booking_histories`;
CREATE TABLE IF NOT EXISTS `booking_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `instructor_user_id` bigint UNSIGNED NOT NULL,
  `student_user_id` bigint UNSIGNED NOT NULL,
  `consultation_slot_id` bigint UNSIGNED NOT NULL,
  `date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` tinyint NOT NULL COMMENT '0=sunday,1=monday,2=tuesday,3=wednesday,4=thursday,5=friday,6=saturday',
  `time` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL COMMENT '0=Pending,1=Approve,2=Cancel,3=Completed',
  `type` tinyint NOT NULL DEFAULT '1' COMMENT '1=In-person,2=Online',
  `start_url` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `join_url` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meeting_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_host_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'zoom,bbb,jitsi',
  `moderator_pw` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'use only for bbb',
  `attendee_pw` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'use only for bbb',
  `cancel_reason` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `send_back_money_status` tinyint DEFAULT '0' COMMENT '1=Yes, 0=No',
  `back_admin_commission` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Admin Commission',
  `back_owner_balance` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Instructor Commission',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `booking_histories_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bundles`
--

DROP TABLE IF EXISTS `bundles`;
CREATE TABLE IF NOT EXISTS `bundles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `overview` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint DEFAULT NULL COMMENT '1=active,0=disable',
  `is_subscription_enable` tinyint NOT NULL DEFAULT '1',
  `access_period` int NOT NULL DEFAULT '0',
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bundles_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bundle_courses`
--

DROP TABLE IF EXISTS `bundle_courses`;
CREATE TABLE IF NOT EXISTS `bundle_courses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `bundle_id` bigint UNSIGNED DEFAULT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cart_management`
--

DROP TABLE IF EXISTS `cart_management`;
CREATE TABLE IF NOT EXISTS `cart_management` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `receiver_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` int UNSIGNED NOT NULL DEFAULT '0',
  `shipping_charge` decimal(12,2) NOT NULL DEFAULT '0.00',
  `consultation_slot_id` bigint UNSIGNED DEFAULT NULL,
  `consultation_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `consultation_date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consultation_available_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bundle_id` bigint UNSIGNED DEFAULT NULL,
  `bundle_course_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `promotion_id` bigint UNSIGNED DEFAULT NULL,
  `coupon_id` bigint UNSIGNED DEFAULT NULL,
  `is_subscription_enable` bigint UNSIGNED NOT NULL,
  `main_price` decimal(8,2) NOT NULL DEFAULT '0.00',
  `price` decimal(8,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(8,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reference` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_feature` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 0=inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `uuid`, `name`, `image`, `is_feature`, `slug`, `meta_title`, `meta_description`, `meta_keywords`, `og_image`, `status`, `created_at`, `updated_at`) VALUES
(1, '31c77dbb-0271-406e-afdd-da92e4a37f92', 'Development', 'uploads_demo/category/1.png', 'no', 'Development', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2025-01-22 06:49:18'),
(2, 'ac42d76f-65cc-463a-8428-733c305215e4', 'IT & Software', 'uploads_demo/category/2.png', 'no', 'IT-Software', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2025-01-22 06:49:08'),
(3, 'd8cde16c-e98b-4991-adf9-f2b150789c90', 'Office Productivity', 'uploads_demo/category/3.png', 'no', 'Office-Productivity', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2025-01-22 06:48:59'),
(4, '07e99f6a-c5b7-4fe1-9503-f180bb8484f9', 'Personal Development', 'uploads_demo/category/4.png', 'no', 'Personal-Development', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2025-01-22 06:48:49'),
(5, '44b94434-0327-4e77-b3b7-ad2523809bce', 'Business', NULL, 'no', 'business', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, '57e18cf4-0050-4baf-8e10-3d9a65eaf8ed', 'Marketing', NULL, 'no', 'marketing', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, '90cd37ac-b804-4095-a471-3651ec40718a', 'Design', NULL, 'no', 'design', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, '4441d186-fab2-4e8e-a4ed-ab7fc24f6e71', 'Health & Fitness', NULL, 'yes', 'Health-Fitness', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2025-01-15 02:40:49'),
(9, 'a1d1c370-5ce4-4bbc-9b27-5e8645282259', 'Finance & Accounting', NULL, 'no', 'finance-accounting', NULL, NULL, NULL, NULL, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

DROP TABLE IF EXISTS `certificates`;
CREATE TABLE IF NOT EXISTS `certificates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `certificate_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `show_number` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'yes' COMMENT 'yes, no',
  `number_x_position` int DEFAULT '0',
  `number_y_position` int DEFAULT '0',
  `number_font_size` int DEFAULT '18',
  `number_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_x_position` int DEFAULT '0',
  `title_y_position` int DEFAULT '0',
  `title_font_size` int DEFAULT '20',
  `title_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `show_date` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes' COMMENT 'yes, no',
  `date_x_position` int DEFAULT '0',
  `date_y_position` int DEFAULT '16',
  `date_font_size` int DEFAULT '30',
  `date_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `show_student_name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes' COMMENT 'yes, no',
  `student_name_x_position` int DEFAULT '0',
  `student_name_y_position` int DEFAULT '16',
  `student_name_font_size` int DEFAULT '32',
  `student_name_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_max_length` int DEFAULT '80',
  `body_x_position` int DEFAULT '0',
  `body_y_position` int DEFAULT '16',
  `body_font_size` int DEFAULT '20',
  `body_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_1_show` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'yes, no',
  `role_1_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_1_signature` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_1_x_position` int DEFAULT '16',
  `role_1_y_position` int DEFAULT '16',
  `role_1_font_size` int DEFAULT '18',
  `role_1_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_2_show` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'yes, no',
  `role_2_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_2_x_position` int DEFAULT '0',
  `role_2_y_position` int DEFAULT '0',
  `role_2_font_size` int DEFAULT '18',
  `role_2_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `certificates_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`id`, `uuid`, `certificate_number`, `image`, `show_number`, `number_x_position`, `number_y_position`, `number_font_size`, `number_font_color`, `title`, `title_x_position`, `title_y_position`, `title_font_size`, `title_font_color`, `show_date`, `date_x_position`, `date_y_position`, `date_font_size`, `date_font_color`, `show_student_name`, `student_name_x_position`, `student_name_y_position`, `student_name_font_size`, `student_name_font_color`, `body`, `body_max_length`, `body_x_position`, `body_y_position`, `body_font_size`, `body_font_color`, `role_1_show`, `role_1_title`, `role_1_signature`, `role_1_x_position`, `role_1_y_position`, `role_1_font_size`, `role_1_font_color`, `role_2_show`, `role_2_title`, `role_2_x_position`, `role_2_y_position`, `role_2_font_size`, `role_2_font_color`, `path`, `status`, `created_at`, `updated_at`) VALUES
(10, 'b19b49e5-f1b3-42d1-a349-fe1161054746', '8029494', NULL, 'no', NULL, NULL, NULL, '#363234', NULL, NULL, NULL, NULL, '#000000', 'yes', NULL, NULL, NULL, '#363234', 'yes', NULL, NULL, NULL, '#363234', NULL, 80, NULL, NULL, NULL, '#363234', NULL, NULL, NULL, NULL, NULL, NULL, '#363234', NULL, NULL, NULL, NULL, NULL, '#000000', NULL, 0, '2025-01-16 05:20:01', '2025-01-30 08:07:16');

-- --------------------------------------------------------

--
-- Table structure for table `certificate_by_instructors`
--

DROP TABLE IF EXISTS `certificate_by_instructors`;
CREATE TABLE IF NOT EXISTS `certificate_by_instructors` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_id` bigint DEFAULT NULL,
  `certificate_id` bigint DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title_x_position` int NOT NULL DEFAULT '0',
  `title_y_position` int NOT NULL DEFAULT '0',
  `title_font_size` int NOT NULL DEFAULT '20',
  `title_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_max_length` int NOT NULL DEFAULT '80',
  `body_x_position` int NOT NULL DEFAULT '0',
  `body_y_position` int NOT NULL DEFAULT '16',
  `body_font_size` int NOT NULL DEFAULT '20',
  `body_font_color` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signature` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_2_x_position` int NOT NULL DEFAULT '0',
  `role_2_y_position` int NOT NULL DEFAULT '10',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `certificate_by_instructors_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

DROP TABLE IF EXISTS `chats`;
CREATE TABLE IF NOT EXISTS `chats` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `course_id` int NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_seen` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
CREATE TABLE IF NOT EXISTS `chat_messages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `incoming_user_id` bigint UNSIGNED DEFAULT NULL,
  `outgoing_user_id` bigint UNSIGNED DEFAULT NULL,
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `view` tinyint DEFAULT '2' COMMENT '1=seen,2=not seen',
  `created_user_type` tinyint DEFAULT NULL COMMENT '1=student,2=instructor',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
CREATE TABLE IF NOT EXISTS `cities` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `state_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `state_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhanmondi', NULL, NULL),
(2, 1, 'Bannai', NULL, NULL),
(3, 2, 'Nirala', NULL, NULL),
(4, 2, 'Zero Point', NULL, NULL),
(5, 3, 'Tomchombridge', NULL, NULL),
(6, 3, 'Cantonment', NULL, NULL),
(7, 4, 'Acton', NULL, NULL),
(8, 4, 'Alamo', NULL, NULL),
(9, 5, 'Albin', NULL, NULL),
(10, 6, 'Bartow', NULL, NULL),
(11, 7, 'Oban', NULL, NULL),
(12, 8, 'Holywood', NULL, NULL),
(13, 9, 'Ely', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `client_logos`
--

DROP TABLE IF EXISTS `client_logos`;
CREATE TABLE IF NOT EXISTS `client_logos` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `client_logos`
--

INSERT INTO `client_logos` (`id`, `name`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'Ovita', 'uploads_demo/client-logo/1.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'Vigon', 'uploads_demo/client-logo/2.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'Betribe', 'uploads_demo/client-logo/3.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'Parsit', 'uploads_demo/client-logo/4.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, 'Karika', 'uploads_demo/client-logo/5.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `consultation_slots`
--

DROP TABLE IF EXISTS `consultation_slots`;
CREATE TABLE IF NOT EXISTS `consultation_slots` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `day` tinyint NOT NULL COMMENT '0=sunday,1=monday,2=tuesday,3=wednesday,4=thursday,5=friday,6=saturday',
  `time` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hour_duration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `minute_duration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

DROP TABLE IF EXISTS `contact_us`;
CREATE TABLE IF NOT EXISTS `contact_us` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_us_issue_id` bigint UNSIGNED DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_us_issues`
--

DROP TABLE IF EXISTS `contact_us_issues`;
CREATE TABLE IF NOT EXISTS `contact_us_issues` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '1=active, 0=deactivated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `contact_us_issues_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
CREATE TABLE IF NOT EXISTS `countries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `short_name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phonecode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `continent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `short_name`, `country_name`, `flag`, `slug`, `phonecode`, `continent`, `created_at`, `updated_at`) VALUES
(1, 'IN', 'India', 'IN', '', '+91', 'Asia', NULL, '2025-01-15 03:20:57'),
(2, 'USA', 'United States', '', 'united-states', '+1', 'North America', NULL, NULL),
(3, 'UK', 'United Kingdom', '', 'united-kingdom', '+44', 'Europe', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
CREATE TABLE IF NOT EXISTS `coupons` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `coupon_code_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `coupon_type` tinyint NOT NULL COMMENT '1=Global,2=Instructor, 3=Course',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=activate, 0=deactivated',
  `creator_id` bigint UNSIGNED DEFAULT NULL COMMENT 'creator_id=user_id',
  `percentage` decimal(8,2) DEFAULT '0.00',
  `minimum_amount` int DEFAULT NULL,
  `maximum_use_limit` int DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `coupons_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_courses`
--

DROP TABLE IF EXISTS `coupon_courses`;
CREATE TABLE IF NOT EXISTS `coupon_courses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint UNSIGNED DEFAULT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_instructors`
--

DROP TABLE IF EXISTS `coupon_instructors`;
CREATE TABLE IF NOT EXISTS `coupon_instructors` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
CREATE TABLE IF NOT EXISTS `courses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `course_type` tinyint NOT NULL DEFAULT '1' COMMENT '1=general, 2=scorm',
  `instructor_id` bigint DEFAULT NULL,
  `category_id` bigint DEFAULT NULL,
  `subcategory_id` bigint DEFAULT NULL,
  `course_language_id` bigint DEFAULT NULL,
  `difficulty_level_id` bigint DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `feature_details` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` decimal(8,2) NOT NULL DEFAULT '0.00',
  `old_price` decimal(8,2) DEFAULT '0.00',
  `learner_accessibility` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'paid,free',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `intro_video_check` tinyint DEFAULT NULL COMMENT '1=normal video, 2=youtube_video',
  `video` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube_video_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_subscription_enable` tinyint NOT NULL DEFAULT '1',
  `private_mode` tinyint NOT NULL DEFAULT '0',
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_featured` tinyint NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=pending, 1=published, 2=waiting_for_review, 3=hold, 4=draft',
  `average_rating` decimal(8,2) DEFAULT '0.00',
  `drip_content` tinyint NOT NULL DEFAULT '1' COMMENT '1=Show All, 2=sequence, 3=unlock after x day, 4=unlock by date, 5=unlock after finish pre-requisite',
  `access_period` int DEFAULT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `courses_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `uuid`, `user_id`, `course_type`, `instructor_id`, `category_id`, `subcategory_id`, `course_language_id`, `difficulty_level_id`, `title`, `subtitle`, `description`, `feature_details`, `price`, `old_price`, `learner_accessibility`, `image`, `intro_video_check`, `video`, `youtube_video_id`, `is_subscription_enable`, `private_mode`, `slug`, `is_featured`, `status`, `average_rating`, `drip_content`, `access_period`, `meta_title`, `meta_description`, `meta_keywords`, `og_image`, `created_at`, `updated_at`, `organization_id`) VALUES
(38, '2f5e0051-c8c6-4354-99bf-3e9ae3e29870', 70, 1, 8, NULL, NULL, NULL, NULL, 'dfh', 'dsfg', 'sdfg', NULL, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 0, 0, 'dfh', 0, 4, 0.00, 1, NULL, NULL, NULL, NULL, NULL, '2025-01-13 03:18:51', '2025-01-13 03:18:51', NULL),
(39, 'aca0fa6c-f7b1-4ff1-a1ee-763aba876445', 70, 1, 8, NULL, NULL, NULL, NULL, 'asdf', 'sadf', 'asdf', NULL, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, 0, 0, 'asdf', 0, 4, 0.00, 1, NULL, NULL, NULL, NULL, NULL, '2025-01-14 23:45:07', '2025-01-14 23:45:07', NULL),
(40, 'ac8835c3-522a-4e2b-b559-a1ecc7fa8130', 71, 1, 9, 8, 24, 1, 2, 'IVF Training Programme for Doctors 2 Days', 'Certificate Course in IUI and Ovulation Induction', 'Expectations at the end of the course, the trainee should be able to:', NULL, 25000.00, 30000.00, 'paid', 'uploads/course/1736929153-1ws7osDeT6.jpg', 2, NULL, '-kc7qu5wxq4', 0, 0, 'IVF-Training-Programme-for-Doctors-2-Days', 0, 1, 0.00, 1, 2, 'IVF Training Programme for Doctors', 'IVF Training Programme for Doctors', 'IVF Training Programme for Doctors', NULL, '2025-01-15 02:45:53', '2025-01-15 03:10:57', NULL),
(41, '695eac6e-6e0e-4752-8560-5b151159651f', 71, 1, 9, 8, 24, 1, 2, 'Advanced Infertility Training Course', '14 days Doctors Training Course', 'Choosing to pursue an IVF fellowship in Delhi at India IVF Fertility is a decision that will greatly impact your career in reproductive medicine.', NULL, 0.00, NULL, 'free', 'uploads/course/1737456692-611dEegOUv.jpg', 2, NULL, 'WbONy7YELoA', 0, 0, 'Advanced-Infertility-Training-Course', 0, 1, 0.00, 2, 14, NULL, NULL, NULL, NULL, '2025-01-21 05:18:51', '2025-02-18 03:36:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_instructor`
--

DROP TABLE IF EXISTS `course_instructor`;
CREATE TABLE IF NOT EXISTS `course_instructor` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_id` bigint UNSIGNED NOT NULL,
  `instructor_id` bigint UNSIGNED NOT NULL,
  `share` int NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_instructor`
--

INSERT INTO `course_instructor` (`id`, `course_id`, `instructor_id`, `share`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(29, 40, 71, 100, 1, NULL, '2025-01-15 03:04:53', '2025-01-15 03:04:53'),
(30, 41, 71, 100, 1, NULL, '2025-01-21 05:23:51', '2025-01-21 05:23:51');

-- --------------------------------------------------------

--
-- Table structure for table `course_languages`
--

DROP TABLE IF EXISTS `course_languages`;
CREATE TABLE IF NOT EXISTS `course_languages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `course_languages_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_languages`
--

INSERT INTO `course_languages` (`id`, `uuid`, `name`, `created_at`, `updated_at`) VALUES
(1, 'fec398b5-c9e5-45ee-94b4-1495ddbd75db', 'English', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, '17e8849b-9587-4a90-ab45-0fba2e81c148', 'Bangla', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, '2eaa0efb-99e0-419b-a51c-0ed08210f2b7', 'Hindi', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, '2fffcb3e-bea5-43a6-840d-f3b2a435ce24', 'Spanish', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, 'c22c508d-1ce1-4f26-98e5-ef4fc4fdb660', 'Arabic', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `course_lectures`
--

DROP TABLE IF EXISTS `course_lectures`;
CREATE TABLE IF NOT EXISTS `course_lectures` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_id` bigint NOT NULL,
  `lesson_id` bigint NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lecture_type` tinyint NOT NULL DEFAULT '2' COMMENT '1=free, 2=paid',
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_duration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_duration_second` double DEFAULT NULL,
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'uploaded_video' COMMENT 'video, youtube, vimeo, resource',
  `vimeo_upload_type` tinyint DEFAULT '1' COMMENT '1=video file upload, 2=vimeo uploaded video id',
  `text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pdf` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slide_document` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `audio` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `after_day` int DEFAULT NULL,
  `unlock_date` date DEFAULT NULL,
  `pre_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `course_lectures_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=273 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_lectures`
--

INSERT INTO `course_lectures` (`id`, `uuid`, `course_id`, `lesson_id`, `title`, `lecture_type`, `file_path`, `url_path`, `file_size`, `file_duration`, `file_duration_second`, `type`, `vimeo_upload_type`, `text`, `image`, `pdf`, `slide_document`, `audio`, `after_day`, `unlock_date`, `pre_ids`, `created_at`, `updated_at`) VALUES
(268, 'c228e426-ccef-4774-9def-e80ccfa5cb6b', 40, 148, 'Fellowship Course', 2, NULL, NULL, NULL, NULL, NULL, 'pdf', 1, NULL, NULL, 'uploads/lecture/1736930074wwUmMambkf.pdf', NULL, NULL, NULL, NULL, NULL, '2025-01-15 03:04:34', '2025-01-15 03:04:34'),
(269, 'fa71e7c0-830d-4f8a-8b80-7c98312f0801', 40, 149, 'Basic evaluation of an Infertile couple', 2, NULL, NULL, NULL, NULL, NULL, 'pdf', 1, NULL, NULL, 'uploads/lecture/1736930629b9daH0jVCX.pdf', NULL, NULL, NULL, NULL, NULL, '2025-01-15 03:13:49', '2025-01-15 03:13:49'),
(270, '62f7c606-98c6-48a8-8fcf-892cec625482', 41, 150, 'Advanced Infertility Training Course of 14 days', 2, NULL, NULL, NULL, NULL, NULL, 'pdf', 1, NULL, NULL, 'uploads/lecture/17374568133i4mQRT8ly.pdf', NULL, NULL, NULL, NULL, NULL, '2025-01-21 05:23:33', '2025-01-21 05:23:33'),
(271, '686f5a15-e399-4c97-9c55-833bb6afe159', 41, 151, 'Fertility enhancing', 2, NULL, 'A94l_Tl2A7k', NULL, '05:00', 300, 'youtube', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-01-21 05:27:03', '2025-01-21 05:27:03'),
(272, 'a831a3c9-c1ab-40c2-a235-75381984f8ba', 41, 152, 'related to Infertility', 2, NULL, NULL, NULL, NULL, NULL, 'text', 1, '<p><!--[if gte mso 9]><xml>\r\n <o:OfficeDocumentSettings>\r\n  <o:AllowPNG/>\r\n </o:OfficeDocumentSettings>\r\n</xml><![endif]--><!--[if gte mso 9]><xml>\r\n <w:WordDocument>\r\n  <w:View>Normal</w:View>\r\n  <w:Zoom>0</w:Zoom>\r\n  <w:TrackMoves/>\r\n  <w:TrackFormatting/>\r\n  <w:DoNotShowRevisions/>\r\n  <w:DoNotPrintRevisions/>\r\n  <w:DoNotShowMarkup/>\r\n  <w:DoNotShowComments/>\r\n  <w:DoNotShowInsertionsAndDeletions/>\r\n  <w:DoNotShowPropertyChanges/>\r\n  <w:PunctuationKerning/>\r\n  <w:ValidateAgainstSchemas/>\r\n  <w:SaveIfXMLInvalid>false</w:SaveIfXMLInvalid>\r\n  <w:IgnoreMixedContent>false</w:IgnoreMixedContent>\r\n  <w:AlwaysShowPlaceholderText>false</w:AlwaysShowPlaceholderText>\r\n  <w:DoNotPromoteQF/>\r\n  <w:LidThemeOther>EN-IN</w:LidThemeOther>\r\n  <w:LidThemeAsian>X-NONE</w:LidThemeAsian>\r\n  <w:LidThemeComplexScript>X-NONE</w:LidThemeComplexScript>\r\n  <w:Compatibility>\r\n   <w:BreakWrappedTables/>\r\n   <w:SnapToGridInCell/>\r\n   <w:WrapTextWithPunct/>\r\n   <w:UseAsianBreakRules/>\r\n   <w:DontGrowAutofit/>\r\n   <w:SplitPgBreakAndParaMark/>\r\n   <w:EnableOpenTypeKerning/>\r\n   <w:DontFlipMirrorIndents/>\r\n   <w:OverrideTableStyleHps/>\r\n  </w:Compatibility>\r\n  <m:mathPr>\r\n   <m:mathFont m:val=\"Cambria Math\"/>\r\n   <m:brkBin m:val=\"before\"/>\r\n   <m:brkBinSub m:val=\"&#45;-\"/>\r\n   <m:smallFrac m:val=\"off\"/>\r\n   <m:dispDef/>\r\n   <m:lMargin m:val=\"0\"/>\r\n   <m:rMargin m:val=\"0\"/>\r\n   <m:defJc m:val=\"centerGroup\"/>\r\n   <m:wrapIndent m:val=\"1440\"/>\r\n   <m:intLim m:val=\"subSup\"/>\r\n   <m:naryLim m:val=\"undOvr\"/>\r\n  </m:mathPr></w:WordDocument>\r\n</xml><![endif]--><!--[if gte mso 9]><xml>\r\n <w:LatentStyles DefLockedState=\"false\" DefUnhideWhenUsed=\"false\"\r\n  DefSemiHidden=\"false\" DefQFormat=\"false\" DefPriority=\"99\"\r\n  LatentStyleCount=\"371\">\r\n  <w:LsdException Locked=\"false\" Priority=\"0\" QFormat=\"true\" Name=\"Normal\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" QFormat=\"true\" Name=\"heading 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 7\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 8\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"9\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"heading 9\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 6\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 7\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 8\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index 9\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 7\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 8\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"toc 9\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Normal Indent\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"footnote text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"annotation text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"header\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"footer\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"index heading\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"35\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"caption\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"table of figures\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"envelope address\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"envelope return\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"footnote reference\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"annotation reference\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"line number\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"page number\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"endnote reference\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"endnote text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"table of authorities\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"macro\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"toa heading\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Bullet\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Number\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Bullet 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Bullet 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Bullet 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Bullet 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Number 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Number 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Number 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Number 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"10\" QFormat=\"true\" Name=\"Title\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Closing\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Signature\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"1\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"Default Paragraph Font\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text Indent\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Continue\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Continue 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Continue 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Continue 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"List Continue 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Message Header\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"11\" QFormat=\"true\" Name=\"Subtitle\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Salutation\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Date\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text First Indent\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text First Indent 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Note Heading\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text Indent 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Body Text Indent 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Block Text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Hyperlink\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"FollowedHyperlink\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"22\" QFormat=\"true\" Name=\"Strong\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"20\" QFormat=\"true\" Name=\"Emphasis\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Document Map\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Plain Text\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"E-mail Signature\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Top of Form\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Bottom of Form\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Normal (Web)\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Acronym\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Address\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Cite\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Code\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Definition\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Keyboard\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Preformatted\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Sample\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Typewriter\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"HTML Variable\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Normal Table\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"annotation subject\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"No List\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Outline List 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Outline List 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Outline List 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Simple 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Simple 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Simple 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Classic 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Classic 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Classic 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Classic 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Colorful 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Colorful 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Colorful 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Columns 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Columns 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Columns 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Columns 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Columns 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 6\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 7\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Grid 8\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 4\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 5\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 6\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 7\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table List 8\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table 3D effects 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table 3D effects 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table 3D effects 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Contemporary\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Elegant\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Professional\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Subtle 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Subtle 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Web 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Web 2\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Web 3\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Balloon Text\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" Name=\"Table Grid\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" UnhideWhenUsed=\"true\"\r\n   Name=\"Table Theme\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" Name=\"Placeholder Text\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"1\" QFormat=\"true\" Name=\"No Spacing\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" SemiHidden=\"true\" Name=\"Revision\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"34\" QFormat=\"true\"\r\n   Name=\"List Paragraph\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"29\" QFormat=\"true\" Name=\"Quote\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"30\" QFormat=\"true\"\r\n   Name=\"Intense Quote\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"60\" Name=\"Light Shading Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"61\" Name=\"Light List Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"62\" Name=\"Light Grid Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"63\" Name=\"Medium Shading 1 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"64\" Name=\"Medium Shading 2 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"65\" Name=\"Medium List 1 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"66\" Name=\"Medium List 2 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"67\" Name=\"Medium Grid 1 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"68\" Name=\"Medium Grid 2 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"69\" Name=\"Medium Grid 3 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"70\" Name=\"Dark List Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"71\" Name=\"Colorful Shading Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"72\" Name=\"Colorful List Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"73\" Name=\"Colorful Grid Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"19\" QFormat=\"true\"\r\n   Name=\"Subtle Emphasis\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"21\" QFormat=\"true\"\r\n   Name=\"Intense Emphasis\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"31\" QFormat=\"true\"\r\n   Name=\"Subtle Reference\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"32\" QFormat=\"true\"\r\n   Name=\"Intense Reference\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"33\" QFormat=\"true\" Name=\"Book Title\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"37\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" Name=\"Bibliography\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"39\" SemiHidden=\"true\"\r\n   UnhideWhenUsed=\"true\" QFormat=\"true\" Name=\"TOC Heading\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"41\" Name=\"Plain Table 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"42\" Name=\"Plain Table 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"43\" Name=\"Plain Table 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"44\" Name=\"Plain Table 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"45\" Name=\"Plain Table 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"40\" Name=\"Grid Table Light\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\" Name=\"Grid Table 1 Light\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\" Name=\"Grid Table 6 Colorful\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\" Name=\"Grid Table 7 Colorful\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"Grid Table 1 Light Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"Grid Table 2 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"Grid Table 3 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"Grid Table 4 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"Grid Table 5 Dark Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"Grid Table 6 Colorful Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"Grid Table 7 Colorful Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\" Name=\"List Table 1 Light\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\" Name=\"List Table 6 Colorful\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\" Name=\"List Table 7 Colorful\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 1\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 2\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 3\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 4\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 5\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"46\"\r\n   Name=\"List Table 1 Light Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"47\" Name=\"List Table 2 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"48\" Name=\"List Table 3 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"49\" Name=\"List Table 4 Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"50\" Name=\"List Table 5 Dark Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"51\"\r\n   Name=\"List Table 6 Colorful Accent 6\"/>\r\n  <w:LsdException Locked=\"false\" Priority=\"52\"\r\n   Name=\"List Table 7 Colorful Accent 6\"/>\r\n </w:LatentStyles>\r\n</xml><![endif]--><!--[if gte mso 10]>\r\n<style>\r\n /* Style Definitions */\r\n table.MsoNormalTable\r\n	{mso-style-name:\"Table Normal\";\r\n	mso-tstyle-rowband-size:0;\r\n	mso-tstyle-colband-size:0;\r\n	mso-style-noshow:yes;\r\n	mso-style-priority:99;\r\n	mso-style-parent:\"\";\r\n	mso-padding-alt:0cm 5.4pt 0cm 5.4pt;\r\n	mso-para-margin-top:0cm;\r\n	mso-para-margin-right:0cm;\r\n	mso-para-margin-bottom:8.0pt;\r\n	mso-para-margin-left:0cm;\r\n	line-height:107%;\r\n	mso-pagination:widow-orphan;\r\n	font-size:11.0pt;\r\n	font-family:\"Calibri\",sans-serif;\r\n	mso-ascii-font-family:Calibri;\r\n	mso-ascii-theme-font:minor-latin;\r\n	mso-hansi-font-family:Calibri;\r\n	mso-hansi-theme-font:minor-latin;\r\n	mso-bidi-font-family:\"Times New Roman\";\r\n	mso-bidi-theme-font:minor-bidi;\r\n	mso-fareast-language:EN-US;}\r\n</style>\r\n<![endif]-->\r\n\r\n</p><p><strong>1st Week–</strong> Complete Andrology</p>\r\n\r\n<p><strong>2nd Week–</strong> ART, Endoscopy, USG</p>\r\n\r\n<p><strong>Course Fees:</strong> INR 100000</p>\r\n\r\n<p><strong>Eligibility:</strong> M.D/MS/DGO/FCPS in Obstetrics &amp;\r\nGynaecology in MCI approved place or D.N.B. in Obstetrics &amp; Gynaecology in\r\nNBE approved place.</p>\r\n\r\n<p><strong>Topics Covered:</strong></p>\r\n\r\n<ul type=\"disc\"><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">IUI\r\n     Stimulation Protocols</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">Fertility\r\n     enhancing Endoscopic Surgery</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">Sonography\r\n     related to Infertility.</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">IVF-ICSI\r\n     Infertility Lab work</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">Cryopreservation</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">Setting\r\n     up of ART units</li><li class=\"MsoNormal\" style=\"mso-margin-top-alt:auto;mso-margin-bottom-alt:auto;\r\n     line-height:normal;mso-list:l0 level1 lfo1;tab-stops:list 36.0pt\">National\r\n     Guidelines by ICMR</li></ul>', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-01-21 05:28:51', '2025-01-21 05:28:51');

-- --------------------------------------------------------

--
-- Table structure for table `course_lecture_views`
--

DROP TABLE IF EXISTS `course_lecture_views`;
CREATE TABLE IF NOT EXISTS `course_lecture_views` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `course_id` bigint NOT NULL,
  `course_lecture_id` bigint NOT NULL,
  `enrollment_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_lecture_views`
--

INSERT INTO `course_lecture_views` (`id`, `user_id`, `course_id`, `course_lecture_id`, `enrollment_id`, `created_at`, `updated_at`) VALUES
(31, 72, 41, 270, 18, '2025-01-21 05:46:56', '2025-01-21 05:46:56'),
(32, 72, 41, 271, 18, '2025-01-21 05:52:57', '2025-01-21 05:52:57'),
(33, 72, 41, 272, 18, '2025-01-21 05:53:09', '2025-01-21 05:53:09');

-- --------------------------------------------------------

--
-- Table structure for table `course_lessons`
--

DROP TABLE IF EXISTS `course_lessons`;
CREATE TABLE IF NOT EXISTS `course_lessons` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `course_lessons_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=153 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_lessons`
--

INSERT INTO `course_lessons` (`id`, `uuid`, `course_id`, `name`, `short_description`, `created_at`, `updated_at`) VALUES
(148, '8a664d57-7733-4ccd-a386-76ceeed1c9c3', 40, 'Counselling of an infertile couple', NULL, '2025-01-15 02:49:48', '2025-01-15 02:49:48'),
(149, '579a1ca9-cd63-4c2c-9b96-ca8c8b8fa028', 40, 'Basic evaluation of an Infertile couple', NULL, '2025-01-15 03:13:01', '2025-01-15 03:13:01'),
(150, '987d3557-6ea7-4f41-bb81-9cb16ca12c49', 41, 'IUI Stimulation Protocols', NULL, '2025-01-21 05:22:51', '2025-01-21 05:22:51'),
(151, 'c1dcc4cd-0032-49d0-90f8-4dab012253c0', 41, 'Fertility enhancing Endoscopic Surgery', NULL, '2025-01-21 05:26:00', '2025-01-21 05:26:00'),
(152, '097ac714-81e3-4cc8-93d4-64181305df41', 41, 'Sonography related to Infertility.', NULL, '2025-01-21 05:27:39', '2025-01-21 05:27:39');

-- --------------------------------------------------------

--
-- Table structure for table `course_resources`
--

DROP TABLE IF EXISTS `course_resources`;
CREATE TABLE IF NOT EXISTS `course_resources` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `course_resources_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_tags`
--

DROP TABLE IF EXISTS `course_tags`;
CREATE TABLE IF NOT EXISTS `course_tags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_id` bigint NOT NULL,
  `tag_id` bigint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_tags`
--

INSERT INTO `course_tags` (`id`, `course_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(90, 40, 8, NULL, NULL),
(91, 41, 8, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_upload_rules`
--

DROP TABLE IF EXISTS `course_upload_rules`;
CREATE TABLE IF NOT EXISTS `course_upload_rules` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
CREATE TABLE IF NOT EXISTS `currencies` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `currency_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_placement` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'before' COMMENT 'before, after',
  `current_currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'on, off',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `currency_code`, `symbol`, `currency_placement`, `current_currency`, `created_at`, `updated_at`) VALUES
(1, 'USD', '$', 'before', 'off', NULL, '2025-01-15 03:20:23'),
(2, 'BDT', '৳', 'before', 'off', NULL, '2025-01-15 03:20:23'),
(3, 'INR', '₹', 'before', 'on', NULL, '2025-01-15 03:20:23'),
(4, 'GBP', '£', 'after', 'off', NULL, '2025-01-15 03:20:23'),
(5, 'MXN', '$', 'before', 'off', NULL, '2025-01-15 03:20:23'),
(6, 'SAR', 'SR', 'before', 'off', NULL, '2025-01-15 03:20:23'),
(7, 'TRY', '₺', 'after', 'off', NULL, '2025-01-15 03:20:23'),
(8, 'ARS', '$', 'before', 'off', NULL, '2025-01-15 03:20:23'),
(9, 'EUR', '€', 'before', 'off', NULL, '2025-01-15 03:20:23');

-- --------------------------------------------------------

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
CREATE TABLE IF NOT EXISTS `devices` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `device_uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_hijacked_at` timestamp NULL DEFAULT NULL,
  `data` json DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `devices_device_uuid_unique` (`device_uuid`),
  KEY `devices_device_type_index` (`device_type`),
  KEY `devices_ip_index` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_user`
--

DROP TABLE IF EXISTS `device_user`;
CREATE TABLE IF NOT EXISTS `device_user` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `device_id` bigint UNSIGNED NOT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `device_user_user_id_device_id_index` (`user_id`,`device_id`),
  KEY `device_user_user_id_index` (`user_id`),
  KEY `device_user_device_id_index` (`device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `difficulty_levels`
--

DROP TABLE IF EXISTS `difficulty_levels`;
CREATE TABLE IF NOT EXISTS `difficulty_levels` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `difficulty_levels_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `difficulty_levels`
--

INSERT INTO `difficulty_levels` (`id`, `uuid`, `name`, `created_at`, `updated_at`) VALUES
(1, 'fc89a122-5918-4a2c-88c3-1c21f1967fbd', 'Higher', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'c4cf5296-ad64-462c-9be7-c072ce09a833', 'Medium', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `discussions`
--

DROP TABLE IF EXISTS `discussions`;
CREATE TABLE IF NOT EXISTS `discussions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `comment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 2=deactivate',
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `comment_as` tinyint NOT NULL COMMENT '1=Instructor, 2=Student',
  `view` tinyint NOT NULL DEFAULT '2' COMMENT '1=seen,2=not seen',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_notification_settings`
--

DROP TABLE IF EXISTS `email_notification_settings`;
CREATE TABLE IF NOT EXISTS `email_notification_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `updates_from_classes` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `updates_from_teacher_discussion` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `activity_on_your_project` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `activity_on_your_discussion_comment` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `reply_comment` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `new_follower` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `new_class_by_someone_you_follow` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `new_live_session` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_notification_settings_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_templates`
--

DROP TABLE IF EXISTS `email_templates`;
CREATE TABLE IF NOT EXISTS `email_templates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '0=inactive, 1-active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_templates_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_templates`
--

INSERT INTO `email_templates` (`id`, `uuid`, `name`, `subject`, `body`, `status`, `created_at`, `updated_at`) VALUES
(2, '30a4ac3c-2164-46b7-bbac-5fe210e8ebc7', 'test email', 'test email', 'test email', 1, '2025-01-22 05:41:01', '2025-01-22 05:41:01');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
CREATE TABLE IF NOT EXISTS `enrollments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `owner_user_id` bigint DEFAULT NULL,
  `course_id` bigint DEFAULT NULL,
  `consultation_slot_id` bigint DEFAULT NULL,
  `bundle_id` bigint DEFAULT NULL,
  `user_package_id` bigint UNSIGNED DEFAULT NULL,
  `completed_time` double DEFAULT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `order_id`, `user_id`, `owner_user_id`, `course_id`, `consultation_slot_id`, `bundle_id`, `user_package_id`, `completed_time`, `start_date`, `end_date`, `status`, `created_at`, `updated_at`) VALUES
(18, 86, 72, 71, 41, NULL, NULL, NULL, NULL, '2025-01-21 11:16:00', '2025-02-04 11:16:00', 1, '2025-01-21 05:46:00', '2025-01-21 05:46:00'),
(19, 87, 72, 71, 40, NULL, NULL, NULL, NULL, '2025-02-18 09:10:44', '2025-02-20 09:10:44', 1, '2025-02-18 03:40:44', '2025-02-18 03:40:44');

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

DROP TABLE IF EXISTS `exams`;
CREATE TABLE IF NOT EXISTS `exams` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `course_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `marks_per_question` int NOT NULL DEFAULT '0',
  `duration` int NOT NULL DEFAULT '0',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'multiple_choice, true_false',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=unpublish, 1=published',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `exams_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `uuid`, `user_id`, `course_id`, `name`, `short_description`, `marks_per_question`, `duration`, `type`, `status`, `created_at`, `updated_at`) VALUES
(13, '1b7feeb4-399d-4551-b28a-8b54460bb3e9', 71, 40, '1 Quiz', NULL, 1, 5, 'true_false', 0, '2025-01-15 03:06:37', '2025-01-15 03:06:37'),
(14, 'c384c114-c35d-44e2-9eb7-8f7285f99e0b', 71, 41, '1st Quiz', NULL, 1, 2, 'multiple_choice', 1, '2025-01-21 05:29:48', '2025-01-21 05:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faq_questions`
--

DROP TABLE IF EXISTS `faq_questions`;
CREATE TABLE IF NOT EXISTS `faq_questions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `question` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faq_questions`
--

INSERT INTO `faq_questions` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'which I enjoy with my whole heart am alone feel?', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a  greater artist than now. When, while the lovely valley with vapour around me, and the meridian.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'which I enjoy with my whole heart am alone feel?', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a  greater artist than now. When, while the lovely valley with vapour around me, and the meridian.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'which I enjoy with my whole heart am alone feel?', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a  greater artist than now. When, while the lovely valley with vapour around me, and the meridian.', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `forum_categories`
--

DROP TABLE IF EXISTS `forum_categories`;
CREATE TABLE IF NOT EXISTS `forum_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 0=disable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `forum_categories_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `forum_posts`
--

DROP TABLE IF EXISTS `forum_posts`;
CREATE TABLE IF NOT EXISTS `forum_posts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `forum_category_id` bigint UNSIGNED DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 0=disable',
  `total_seen` bigint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `forum_posts_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `forum_post_comments`
--

DROP TABLE IF EXISTS `forum_post_comments`;
CREATE TABLE IF NOT EXISTS `forum_post_comments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `forum_post_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `comment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=active, 0=disable',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `forum_post_comments_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `generate_contents`
--

DROP TABLE IF EXISTS `generate_contents`;
CREATE TABLE IF NOT EXISTS `generate_contents` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `is_image` tinyint NOT NULL DEFAULT '0',
  `service` tinyint NOT NULL,
  `keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creativity` tinyint NOT NULL,
  `variation` tinyint NOT NULL,
  `language` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `output` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gmeet_settings`
--

DROP TABLE IF EXISTS `gmeet_settings`;
CREATE TABLE IF NOT EXISTS `gmeet_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `calender_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gmeet_settings`
--

INSERT INTO `gmeet_settings` (`id`, `user_id`, `calender_id`, `timezone`, `token`, `status`, `created_at`, `updated_at`) VALUES
(3, 71, 'c_da97df418213def930a644ae8ded4ce37cb1d4174decbed587e39724fd347254@group.calendar.google.com', 'Asia/Kolkata', '{\"access_token\":\"ya29.a0AXeO80QVejz1TSNfrD9OOJ9bfRsyny58BlQmN2O-R4s6sxuchdx8fWCcE2p5zeHijC92LFup6KqXNS117-f2eiMtHgSvR7Ghi2OkUX0IDJ1lsclfJLETx8r145no9PPzEHoB2b7s15SxQ7icDqwYiZlMeyr3g1iJj4b466YUaCgYKAYgSARESFQHGX2MisHFzPpVU_NIEbGM0o-5T-g0175\",\"expires_in\":3599,\"refresh_token\":\"1\\/\\/04-6gDOVF3eOdCgYIARAAGAQSNwF-L9IrIYnDg66pbXn_KoonqpmKDdbbDyEptGBFdRu0jqbZ_yTlWaKx7FC4p1xTco5DxsB1YSI\",\"scope\":\"https:\\/\\/www.googleapis.com\\/auth\\/calendar\",\"token_type\":\"Bearer\",\"created\":1739869283}', 1, '2025-02-18 03:30:01', '2025-02-18 03:31:23');

-- --------------------------------------------------------

--
-- Table structure for table `homes`
--

DROP TABLE IF EXISTS `homes`;
CREATE TABLE IF NOT EXISTS `homes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `banner_mini_words_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner_first_line_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_second_line_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_second_line_changeable_words` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner_third_line_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner_first_button_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_first_button_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner_second_button_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_second_button_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `special_feature_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `courses_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `product_area` tinyint NOT NULL DEFAULT '0',
  `bundle_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `top_category_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `consultation_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `instructor_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `video_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `customer_says_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `achievement_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `faq_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `instructor_support_area` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=disable',
  `category_courses_area` tinyint NOT NULL DEFAULT '0',
  `upcoming_courses_area` tinyint NOT NULL DEFAULT '0',
  `subscription_show` tinyint NOT NULL DEFAULT '1',
  `saas_show` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `homes`
--

INSERT INTO `homes` (`id`, `banner_mini_words_title`, `banner_first_line_title`, `banner_second_line_title`, `banner_second_line_changeable_words`, `banner_third_line_title`, `banner_subtitle`, `banner_first_button_name`, `banner_first_button_link`, `banner_second_button_name`, `banner_second_button_link`, `banner_image`, `special_feature_area`, `courses_area`, `product_area`, `bundle_area`, `top_category_area`, `consultation_area`, `instructor_area`, `video_area`, `customer_says_area`, `achievement_area`, `faq_area`, `instructor_support_area`, `category_courses_area`, `upcoming_courses_area`, `subscription_show`, `saas_show`, `created_at`, `updated_at`) VALUES
(1, '[\"Come\",\"for\",\"learn\"]', 'A Better', 'Learning', '[\"Future\",\"Platform\",\"Era\",\"Point\",\"Area\"]', 'Starts Here.', 'While the lovely valley teems with vapour around me, and the meridian sun strikes the upper', 'Take A Tour', '#', 'Popular Courses', '#', 'uploads_demo/home/hero-img.png', 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `home_special_features`
--

DROP TABLE IF EXISTS `home_special_features`;
CREATE TABLE IF NOT EXISTS `home_special_features` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructors`
--

DROP TABLE IF EXISTS `instructors`;
CREATE TABLE IF NOT EXISTS `instructors` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  `country_id` bigint DEFAULT NULL,
  `province_id` bigint DEFAULT NULL,
  `state_id` bigint DEFAULT NULL,
  `city_id` bigint UNSIGNED DEFAULT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `professional_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consultancy_area` tinyint NOT NULL DEFAULT '3',
  `about_me` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `gender` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_link` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_private` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `remove_from_web_search` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `auto_content_approval` tinyint NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '1=approved, 0=pending',
  `is_subscription_enable` tinyint DEFAULT '0',
  `is_offline` tinyint NOT NULL DEFAULT '0' COMMENT 'offline status',
  `offline_message` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'offline message',
  `consultation_available` tinyint DEFAULT '0' COMMENT '1=yes, 0=no',
  `hourly_rate` int DEFAULT '0',
  `hourly_old_rate` decimal(10,2) DEFAULT NULL,
  `available_type` tinyint DEFAULT '3' COMMENT '1=In-person, 0=Online, 3=Both',
  `cv_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cv_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `instructors_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructors`
--

INSERT INTO `instructors` (`id`, `uuid`, `user_id`, `organization_id`, `country_id`, `province_id`, `state_id`, `city_id`, `first_name`, `last_name`, `professional_title`, `phone_number`, `postal_code`, `address`, `consultancy_area`, `about_me`, `gender`, `social_link`, `slug`, `is_private`, `remove_from_web_search`, `auto_content_approval`, `status`, `is_subscription_enable`, `is_offline`, `offline_message`, `consultation_available`, `hourly_rate`, `hourly_old_rate`, `available_type`, `cv_file`, `cv_filename`, `level_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(8, 'a9164978-76fd-4d43-afaa-174b0bde4317', 70, NULL, 2, NULL, NULL, NULL, 'Arpit', 'Agrawal', 'dfh', '9412552625', '204101', 'Mursan Gate Road', 3, 'df', 'Male', '{\"facebook\":null,\"twitter\":null,\"linkedin\":null,\"pinterest\":null}', 'Arpit-Agrawal', 'no', 'no', 0, 1, 0, 0, NULL, 0, 0, NULL, 3, NULL, NULL, NULL, '2025-01-13 03:16:02', '2025-01-13 03:16:02', NULL),
(9, '1d45f285-87ac-4b8c-8d8d-ed85ee5915e6', 71, NULL, NULL, NULL, NULL, NULL, 'Sandeep', 'Kumar', 'Dr', '8178206697', NULL, 'Noida 18', 3, 'testing purpose', NULL, NULL, 'Sandeep-Kumar', 'no', 'no', 0, 1, 0, 0, NULL, 0, 0, NULL, 3, 'uploads/user/1736921476tSaH01GTdh.pdf', '13-01-25_NRI_Document_.pdf', NULL, '2025-01-15 00:41:16', '2025-01-15 02:39:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `instructor_awards`
--

DROP TABLE IF EXISTS `instructor_awards`;
CREATE TABLE IF NOT EXISTS `instructor_awards` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `instructor_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `winning_year` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `instructor_awards_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_certificates`
--

DROP TABLE IF EXISTS `instructor_certificates`;
CREATE TABLE IF NOT EXISTS `instructor_certificates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `instructor_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `passing_year` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `instructor_certificates_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_consultation_day_statuses`
--

DROP TABLE IF EXISTS `instructor_consultation_day_statuses`;
CREATE TABLE IF NOT EXISTS `instructor_consultation_day_statuses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `day` tinyint NOT NULL COMMENT '0=sunday,1=monday,2=tuesday,3=wednesday,4=thursday,5=friday,6=saturday',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_features`
--

DROP TABLE IF EXISTS `instructor_features`;
CREATE TABLE IF NOT EXISTS `instructor_features` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructor_features`
--

INSERT INTO `instructor_features` (`id`, `logo`, `title`, `subtitle`, `created_at`, `updated_at`) VALUES
(1, 'uploads_demo/instructor_feature/build-brand.png', 'Build your Bran', 'Serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'uploads_demo/instructor_feature/instructor-support-2.png', 'Inspire learners', 'Serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'uploads_demo/instructor_feature/top-instructor-heading-img.png', 'Get rewarded', 'Serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_procedures`
--

DROP TABLE IF EXISTS `instructor_procedures`;
CREATE TABLE IF NOT EXISTS `instructor_procedures` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructor_procedures`
--

INSERT INTO `instructor_procedures` (`id`, `image`, `title`, `subtitle`, `created_at`, `updated_at`) VALUES
(1, 'uploads_demo/instructor_procedure/become-instructor-1.jpg', 'Plan Your Curriculum', 'Serenity has taken possession of my entire soul, like these sweet mornings spring which I enjoy with my whole heart. I am alone, and feel the charm existence in this spot, which was created for the bliss of souls like mine so happy, my dear friend, so absorbed in the exquisite sense of mere tranquil existence, that I neglect my talents.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'uploads_demo/instructor_procedure/become-instructor-2.jpg', 'Plan Your Curriculum', 'Serenity has taken possession of my entire soul, like these sweet mornings spring which I enjoy with my whole heart. I am alone, and feel the charm existence in this spot, which was created for the bliss of souls like mine so happy, my dear friend, so absorbed in the exquisite sense of mere tranquil existence, that I neglect my talents.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'uploads_demo/instructor_procedure/become-instructor-3.jpg', 'Plan Your Curriculum', 'Serenity has taken possession of my entire soul, like these sweet mornings spring which I enjoy with my whole heart. I am alone, and feel the charm existence in this spot, which was created for the bliss of souls like mine so happy, my dear friend, so absorbed in the exquisite sense of mere tranquil existence, that I neglect my talents.', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `instructor_skill`
--

DROP TABLE IF EXISTS `instructor_skill`;
CREATE TABLE IF NOT EXISTS `instructor_skill` (
  `instructor_id` bigint UNSIGNED NOT NULL,
  `skill_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `instructor_supports`
--

DROP TABLE IF EXISTS `instructor_supports`;
CREATE TABLE IF NOT EXISTS `instructor_supports` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `button_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructor_supports`
--

INSERT INTO `instructor_supports` (`id`, `logo`, `title`, `subtitle`, `button_name`, `button_link`, `created_at`, `updated_at`) VALUES
(1, 'uploads_demo/instructor_support/instructor-support-1.png', 'Courses', 'Single stroke at the present moment and yet I feel that was', 'Popular Courses', '/courses', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'uploads_demo/instructor_support/instructor-support-2.png', 'Expert instructor', 'Single stroke at the present moment and yet I feel that was', 'Explore Instructor', '/all-instructor', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'uploads_demo/instructor_support/instructor-support-3.png', '27/4 online support', 'Single stroke at the present moment and yet I feel that was', 'Support Center', '/support-ticket-faq', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

DROP TABLE IF EXISTS `languages`;
CREATE TABLE IF NOT EXISTS `languages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `language` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rtl` tinyint NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=active,2=inactive',
  `default_language` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'on,off',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `languages_language_unique` (`language`),
  UNIQUE KEY `languages_iso_code_unique` (`iso_code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `language`, `iso_code`, `flag`, `rtl`, `status`, `default_language`, `created_at`, `updated_at`) VALUES
(1, 'EN ( English )', 'en', 'uploads/flag/1737024851-hRbbntTFHL.jpg', 0, 1, 'on', NULL, '2025-01-16 05:24:11');

-- --------------------------------------------------------

--
-- Table structure for table `learn_key_points`
--

DROP TABLE IF EXISTS `learn_key_points`;
CREATE TABLE IF NOT EXISTS `learn_key_points` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=166 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `learn_key_points`
--

INSERT INTO `learn_key_points` (`id`, `course_id`, `name`, `created_at`, `updated_at`) VALUES
(144, 38, 'dfg', '2025-01-13 03:18:51', '2025-01-13 03:18:51'),
(145, 39, 'sdf', '2025-01-14 23:45:07', '2025-01-14 23:45:07'),
(146, 40, 'Counselling of an infertile couple', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(147, 40, 'Basic evaluation of an Infertile couple', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(148, 40, 'Ovulation Induction Protocols', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(149, 40, 'Oral ovulogens, Gonadotrophins, Agonists', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(150, 40, 'Antagonists, Insulin sensitizers, aromatase inhibitors.', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(151, 40, 'Role of ultrasound for IUI practice.', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(152, 40, 'The ultrasound-based decision on stimulation protocols', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(153, 40, 'Ultrasound for decision making on a trigger', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(154, 40, 'Optimizing IUI', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(155, 40, 'Medical management of male infertility', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(156, 40, 'Setting up of IUI Lab', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(157, 40, 'Semen preparation techniques', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(158, 40, 'Live demonstration of various methods of IUI', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(159, 40, 'Hands-on semen preparation', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(160, 40, 'IUI and Ovulation Induction Training Program (with hands-on Semen preparation)', '2025-01-15 02:45:53', '2025-01-15 03:11:47'),
(161, 41, 'Counselling of an infertile couple', '2025-01-21 05:18:51', '2025-02-18 03:36:43'),
(162, 41, 'Basic evaluation of an Infertile couple', '2025-01-21 05:18:51', '2025-02-18 03:36:43'),
(163, 41, 'Ovulation Induction Protocols', '2025-01-21 05:18:51', '2025-02-18 03:36:43'),
(164, 41, 'Oral ovulogens, Gonadotrophins, Agonists', '2025-01-21 05:18:51', '2025-02-18 03:36:43'),
(165, 41, 'Antagonists, Insulin sensitizers, aromatase inhibitors.', '2025-01-21 05:18:51', '2025-02-18 03:36:43');

-- --------------------------------------------------------

--
-- Table structure for table `live_classes`
--

DROP TABLE IF EXISTS `live_classes`;
CREATE TABLE IF NOT EXISTS `live_classes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `class_topic` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `duration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'duration must be minutes',
  `start_url` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `join_url` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meeting_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meeting_host_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'zoom,bbb,jitsi',
  `moderator_pw` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'use only for bbb',
  `attendee_pw` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'use only for bbb',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `live_classes_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `live_classes`
--

INSERT INTO `live_classes` (`id`, `uuid`, `user_id`, `course_id`, `class_topic`, `date`, `time`, `duration`, `start_url`, `join_url`, `meeting_id`, `meeting_password`, `meeting_host_name`, `moderator_pw`, `attendee_pw`, `created_at`, `updated_at`) VALUES
(19, 'c6c251c3-718e-4045-b15c-ef0064cc9a70', 71, 41, 'tests', '2025-02-19', '14:49:00', '30', NULL, 'https://meet.google.com/xzq-qbvb-uik', '1685383304', NULL, 'gmeet', NULL, NULL, '2025-02-18 03:49:17', '2025-02-18 03:49:19');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
CREATE TABLE IF NOT EXISTS `menus` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` tinyint DEFAULT NULL COMMENT '1=static, 2=dynamic',
  `status` tinyint DEFAULT NULL COMMENT '1=active, 2=deactivated',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `slug`, `url`, `type`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Blogs', 'blogs', NULL, 1, 2, '2022-12-04 17:05:33', '2025-01-16 05:25:08'),
(2, 'About', 'about', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'Contact', 'contact', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'Support', 'support-ticket-faq', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, 'Privacy Policy', 'privacy-policy', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'Cookie Policy', 'cookie-policy', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'Terms & Conditions', 'terms-conditions', NULL, 1, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, 'About', 'about', NULL, 3, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(9, 'FQA', 'faq', NULL, 3, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(10, 'Blogs', 'blogs', NULL, 3, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(11, 'Contact', 'contact-us', NULL, 4, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(12, 'Support', 'support-ticket-faq', NULL, 4, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(13, 'Courses', 'courses', NULL, 4, 1, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(14, 'Refund Policy', 'refund-policy', NULL, 1, 1, '2022-12-04 23:05:33', '2022-12-04 23:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `metas`
--

DROP TABLE IF EXISTS `metas`;
CREATE TABLE IF NOT EXISTS `metas` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keyword` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `metas_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `metas`
--

INSERT INTO `metas` (`id`, `uuid`, `slug`, `page_name`, `meta_title`, `meta_description`, `meta_keyword`, `og_image`, `created_at`, `updated_at`) VALUES
(1, '4bcd0b6f-5692-4966-8a4e-8884d72edaa4', 'home', 'Home', 'Home', 'LMSZai Learning management system', 'Lmszai, Lms, Learning, Course', NULL, NULL, '2023-07-18 07:44:59'),
(2, '3c3ef58d-d459-441b-9b90-370f840b2da1', 'course', 'Course List', 'Courses', 'LMSZai Course List', 'Lmszai, Lms, Learning, Course', NULL, NULL, '2023-07-18 07:44:59'),
(5, '62892323-3220-408d-81ea-8875dc1065f4', 'blog', 'Blog List', 'Blog', 'LMSZAI Blog', 'blog, course', NULL, NULL, '2023-07-18 07:44:59'),
(7, '4869c7e6-9635-4203-850a-09a41f4954cc', 'about_us', 'About Us', 'About Us', 'LMSZAI About Us', 'about us', NULL, NULL, '2023-07-18 07:44:59'),
(8, 'b7b70870-0248-4781-a9a3-a76cffefb534', 'contact_us', 'Contact Us', 'Contact Us', 'LMSZAI contact us', 'lmszai, contact us', NULL, NULL, '2023-07-18 07:44:59'),
(9, '07d0a702-7a57-428f-8003-c172679ecbd2', 'support_faq', 'Support Page', 'Support', 'LMSZAI support ticket', 'lmszai, support, ticket', NULL, NULL, '2023-07-18 07:44:59'),
(10, 'f00f9d36-6b9c-47ee-8649-8f50a2f9fe7a', 'privacy_policy', 'Privacy Policy', 'Privacy Policy', 'LMSZAI Privacy Policy', 'lmszai, privacy, policy', NULL, NULL, '2023-07-18 07:44:59'),
(11, 'f74400a5-415f-4604-849e-a03e4896ff99', 'cookie_policy', 'Cookie Policy', 'Cookie Policy', 'LMSZAI Cookie Policy', 'lmszai, cookie, policy', NULL, NULL, '2023-07-18 07:44:59'),
(12, '2e0f0a6e-c573-475c-8913-95e241504c1a', 'faq', 'FAQ', 'FAQ', 'LMSZAI FAQ', 'lmszai, faq', NULL, NULL, '2023-07-18 07:44:59'),
(13, '2e0f0a6e-c573-479c-8913-95e241504c1a', 'terms_and_condition', 'Terms & Conditions', 'Terms & Conditions', 'LMSZAI Terms & Conditions Policy', 'Terms,Conditions', NULL, NULL, '2023-07-18 07:44:59'),
(14, '2e0f0a6e-c573-479c-8913-95e24150000a', 'refund_policy', 'Refund Policy', 'Refund Policy', 'LMSZAI Refund Policy', 'Refund Policies', NULL, NULL, '2023-07-18 07:44:59'),
(51, 'd538d469-265f-44fc-95b9-dc57d10f8c81', 'default', 'Default', 'Demo Title', 'Demo Description', 'Demo Keywords', '', NULL, NULL),
(52, 'a241f1cb-3711-4609-90b2-976cb1ab53f7', 'auth', 'Auth Page', 'Auth Page', 'Auth Page Meta Description', 'Auth Page Meta Keywords', '', NULL, NULL),
(53, '26092a11-6aea-44ce-8880-41b47c692324', 'bundle', 'Bundle List', 'Bundle List', 'Bundle List Page Meta Description', 'Bundle List Page Meta Keywords', '', NULL, NULL),
(54, '42c68cfa-028f-4ffd-b4a0-b8da50978854', 'consultation', 'Consultation List', 'Consultation List', 'Consultation List Page Meta Description', 'Consultation List Page Meta Keywords', '', NULL, NULL),
(55, '857e3c5c-8430-4c5d-b009-e8f7e33dceb0', 'instructor', 'Instructor List', 'Instructor List', 'Instructor List Page Meta Description', 'Instructor List Page Meta Keywords', '', NULL, NULL),
(56, '2f9557c3-c10e-4b47-bf1c-040b6f0182e3', 'saas', 'Saas List', 'Saas List', 'Saas List Page Meta Description', 'Saas List Page Meta Keywords', '', NULL, NULL),
(57, 'b945d05c-d72b-4d1e-838d-f552c769d28f', 'subscription', 'Subscription List', 'Subscription List', 'Subscription List Page Meta Description', 'Subscription List Page Meta Keywords', '', NULL, NULL),
(58, 'a26d5ab1-1fd5-4eeb-9b32-04469f751cbf', 'verify_certificate', 'Verify certificate List', 'Verify certificate List', 'Verify certificate List Page Meta Description', 'Verify certificate List Page Meta Keywords', '', NULL, NULL),
(59, 'e5089c78-bca2-4d57-9cd4-2f3792d09810', 'forum', 'Forum', 'Forum', 'Forum Page Meta Description', 'Forum Page Meta Keywords', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=234 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2020_10_13_140209_create_devices_table', 1),
(6, '2020_10_13_150113_create_device_user_table', 1),
(7, '2022_03_08_120002_create_categories_table', 1),
(8, '2022_03_08_124911_create_blogs_table', 1),
(9, '2022_03_10_113530_create_subcategories_table', 1),
(10, '2022_03_10_114913_create_tags_table', 1),
(11, '2022_03_10_120141_create_difficulty_levels_table', 1),
(12, '2022_03_10_120351_create_course_languages_table', 1),
(13, '2022_03_12_120608_create_currencies_table', 1),
(14, '2022_03_13_084533_create_instructors_table', 1),
(15, '2022_03_13_084819_create_settings_table', 1),
(16, '2022_03_13_100229_create_instructor_certificates_table', 1),
(17, '2022_03_14_052503_create_instructor_awards_table', 1),
(18, '2022_03_14_123059_create_metas_table', 1),
(19, '2022_03_15_092420_create_languages_table', 1),
(20, '2022_03_21_105943_create_countries_table', 1),
(21, '2022_03_21_110018_create_states_table', 1),
(22, '2022_03_21_110027_create_cities_table', 1),
(23, '2022_03_22_123520_create_user_cards_table', 1),
(24, '2022_03_23_061124_create_email_notification_settings_table', 1),
(25, '2022_03_23_104316_create_courses_table', 1),
(26, '2022_03_23_104847_create_course_tags_table', 1),
(27, '2022_03_29_130632_create_course_lessons_table', 1),
(28, '2022_03_29_130734_create_course_lectures_table', 1),
(29, '2022_04_02_104955_create_exams_table', 1),
(30, '2022_04_02_111930_create_questions_table', 1),
(31, '2022_04_02_112024_create_question_options_table', 1),
(32, '2022_04_02_124631_create_take_exams_table', 1),
(33, '2022_04_02_131147_create_answers_table', 1),
(34, '2022_04_02_132217_create_course_lecture_views_table', 1),
(35, '2022_04_03_093413_create_products_table', 1),
(36, '2022_04_07_105025_create_cart_management_table', 1),
(37, '2022_04_08_081131_create_wishlists_table', 1),
(38, '2022_04_09_060811_create_contact_us_issues_table', 1),
(39, '2022_04_09_060926_create_contact_us_table', 1),
(40, '2022_04_11_041217_create_about_us_generals_table', 1),
(41, '2022_04_11_041343_create_our_histories_table', 1),
(42, '2022_04_11_041419_create_team_members_table', 1),
(43, '2022_04_11_043000_create_instructor_supports_table', 1),
(44, '2022_04_11_043147_create_client_logos_table', 1),
(45, '2022_04_14_094216_create_instructor_features_table', 1),
(46, '2022_04_14_094313_create_instructor_procedures_table', 1),
(47, '2022_04_15_051038_create_faq_questions_table', 1),
(48, '2022_04_15_075433_create_home_special_features_table', 1),
(49, '2022_04_15_093248_create_homes_table', 1),
(50, '2022_04_16_085648_create_blog_categories_table', 1),
(51, '2022_04_16_111415_create_blog_tags_table', 1),
(52, '2022_04_18_071259_create_blog_comments_table', 1),
(53, '2022_04_18_103636_create_students_table', 1),
(54, '2022_04_20_090721_create_assignments_table', 1),
(55, '2022_04_21_063711_create_assignment_submits_table', 1),
(56, '2022_04_21_072930_create_assignment_files_table', 1),
(57, '2022_04_22_084931_create_course_resources_table', 1),
(58, '2022_04_22_101227_create_notice_boards_table', 1),
(59, '2022_04_23_044138_create_live_classes_table', 1),
(60, '2022_04_24_121452_create_orders_table', 1),
(61, '2022_04_24_121712_create_order_items_table', 1),
(62, '2022_04_24_122152_create_order_billing_addresses_table', 1),
(63, '2022_04_26_143537_create_coupons_table', 1),
(64, '2022_04_26_145556_create_coupon_instructors_table', 1),
(65, '2022_04_26_145742_create_coupon_courses_table', 1),
(66, '2022_04_27_124958_create_withdraws_table', 1),
(67, '2022_04_29_140534_create_reviews_table', 1),
(68, '2022_04_30_140200_create_discussions_table', 1),
(69, '2022_05_01_015615_create_learn_key_points_table', 1),
(70, '2022_05_01_015853_add_average_rating_to_courses_table', 1),
(71, '2022_05_08_183053_create_certificates_table', 1),
(72, '2022_05_09_122033_create_ranking_levels_table', 1),
(73, '2022_05_10_130657_add_video_to_courses_table', 1),
(74, '2022_05_11_113029_add_original_name_and_size_to_assignments_table', 1),
(75, '2022_05_11_122523_add_original_name_and_size_to_assignment_submits_table', 1),
(76, '2022_05_11_182134_add_view_to_discussions_table', 1),
(77, '2022_05_11_192633_create_support_ticket_questions_table', 1),
(78, '2022_05_12_121255_create_tickets_table', 1),
(79, '2022_05_12_121306_create_ticket_messages_table', 1),
(80, '2022_05_12_121540_create_ticket_departments_table', 1),
(81, '2022_05_12_121557_create_ticket_related_services_table', 1),
(82, '2022_05_12_121621_create_ticket_priorities_table', 1),
(83, '2022_05_12_175640_create_certificate_by_instructors_table', 1),
(84, '2022_05_13_165207_create_chat_messages_table', 1),
(85, '2022_05_15_112035_create_permission_tables', 1),
(86, '2022_05_16_125530_add_provider_id_and_avatar_to_users_table', 1),
(87, '2022_05_18_125922_create_pages_table', 1),
(88, '2022_05_18_152824_create_notifications_table', 1),
(89, '2022_05_18_161357_create_menus_table', 1),
(90, '2022_05_19_192216_create_email_templates_table', 1),
(91, '2022_05_22_165419_create_user_paypals_table', 1),
(92, '2022_05_25_131858_add_images_to_about_us_generals_table', 1),
(93, '2022_05_25_220619_create_student_certificates_table', 1),
(94, '2022_05_26_171757_create_promotions_table', 1),
(95, '2022_05_26_172008_create_promotion_courses_table', 1),
(96, '2022_05_27_154633_create_special_promotion_tags_table', 1),
(97, '2022_05_27_154757_create_special_promotion_tag_courses_table', 1),
(98, '2022_05_28_185325_add_subtitle_to_courses', 1),
(99, '2022_05_28_191647_create_course_upload_rules_table', 1),
(100, '2022_05_31_131109_add_forgot_token_to_users', 1),
(101, '2022_06_01_114750_add_cv_file_and_filename_to_instructors', 1),
(102, '2022_06_13_132354_create_policies_table', 1),
(103, '2022_06_14_180425_add_conversion_rate_and_current_currency_and_currency_amount_to_orders', 1),
(104, '2022_06_15_181443_add_default_language_to_languages', 1),
(105, '2022_07_05_171632_create_banks_table', 1),
(106, '2022_07_06_171634_add_field_to_orders_table', 1),
(107, '2022_07_20_114546_add_meeting_host_name_and_moderator_pw_and_attendee_pw_to_live_classes_table', 1),
(108, '2022_07_22_123555_add_paystack_refrence_number_to_orders_table', 1),
(109, '2022_07_25_151244_add_intro_video_check_and_into_youtube_video_id_to_courses_table', 1),
(110, '2022_08_04_160730_add_city_id_to_instructors', 1),
(111, '2022_08_06_140811_create_bundles_table', 1),
(112, '2022_08_06_140834_create_bundle_courses_table', 1),
(113, '2022_08_08_134556_add_bundle_id_to_wishlists', 1),
(114, '2022_08_08_181304_add_bundle_id_and_bundle_course_ids_to_cart_management', 1),
(115, '2022_08_08_193241_add_bundle_id_to_order_items', 1),
(116, '2022_08_11_180251_create_forum_categories_table', 1),
(117, '2022_08_11_183543_create_forum_posts_table', 1),
(118, '2022_08_12_113405_create_forum_post_comments_table', 1),
(119, '2022_08_13_170419_add_available_and_hourly_rate_to_instructors_table', 1),
(120, '2022_08_13_175625_create_consultation_slots_table', 1),
(121, '2022_08_16_152302_create_instructor_consultation_day_statuses_table', 1),
(122, '2022_08_16_180220_create_booking_histories_table', 1),
(123, '2022_08_18_160213_add_consultation_slot_id_and_consultation_details_and_consultation_date_to_cart_management_table', 1),
(124, '2022_08_19_114213_add_consultation_slot_id_and_consultation_date_to_order_items_table', 1),
(125, '2022_08_22_160209_add_some_new_fields_to_course_lectures_table', 1),
(126, '2022_08_30_115403_add_new_attributes_to_homes_table', 1),
(127, '2022_09_07_185945_add_start_url_to_live_classes_table', 1),
(128, '2022_09_07_193347_add_start_url_to_booking_histories_table', 1),
(129, '2022_09_08_124610_add_is_affiliator_in_user_table', 1),
(130, '2022_09_08_124610_add_is_reference_in_cart_management_table', 1),
(131, '2022_09_08_124610_create_affiliate_request_table', 1),
(132, '2022_09_08_124610_create_zoom_settings_table', 1),
(133, '2022_09_24_121452_create_affiliate_history_table', 1),
(134, '2022_09_24_121452_create_transaction_table', 1),
(135, '2022_10_10_151609_create_scorm_tables', 1),
(136, '2022_10_10_163101_add_scorm_related_column_in_tables', 1),
(137, '2022_10_10_163914_add_vimeo_upload_type_to_course_lectures', 1),
(138, '2022_10_13_163940_add_two_columns_in_scorm_table', 1),
(139, '2022_10_13_172655_add_completed_time_in_order_items_table', 1),
(140, '2022_10_15_122521_add_drip_content_in_courses_table', 1),
(141, '2022_10_15_122738_add_columns_in_course_lessons_table', 1),
(142, '2022_10_17_124610_add_error_msg_in_order_table', 1),
(143, '2022_10_18_154121_create_enrollments_table', 1),
(144, '2022_10_18_200250_add_ranking_level_column_in_instructures_table', 1),
(145, '2022_10_19_120829_add_access_period_in_bundles_table', 1),
(146, '2022_10_19_182826_add_enrollment_id_in_course_lecture_views_table', 1),
(147, '2022_10_23_161315_add_status_column_in_certificates_table', 1),
(148, '2022_10_24_171913_add_column_in_certificate_by_instructors_table', 1),
(149, '2022_10_25_155804_add_certificate_number_in_student_certificates_table', 1),
(150, '2022_10_25_184424_add_mobile_number_filed_in_users_table', 1),
(151, '2022_10_26_113449_create_gmeet_seetings_table', 1),
(152, '2022_10_28_121109_create_course_instructors_table', 1),
(153, '2022_11_01_135508_create_packages_table', 1),
(154, '2022_11_01_171131_create_user_packages_table', 1),
(155, '2022_11_01_183602_add_is_subscription_enable_in_courses_table', 1),
(156, '2022_11_03_132149_add_column_in_homes_table', 1),
(157, '2022_11_03_170747_create_payments_table', 1),
(158, '2022_11_05_171546_add_consultancy_area_to_instructors_table', 1),
(159, '2022_11_05_171546_add_lat_long_to_users_table', 1),
(160, '2022_11_07_155848_add_level_column_in_packages_table', 1),
(161, '2022_11_08_154156_add_user_package_id_in_enrollments_table', 1),
(162, '2022_11_08_185200_add_column_in_cart_management_table', 1),
(163, '2022_11_10_164850_create_monthly_distribution_histories_table', 1),
(164, '2022_11_11_121955_add_field_to_ranking_levels_table', 1),
(165, '2022_11_11_160210_create_subscription_commission_histories_table', 1),
(166, '2022_11_11_175319_create_skills_table', 1),
(167, '2022_11_11_195218_create_instructor_skills_table', 1),
(168, '2022_11_12_151558_add_old_price_to_courses_table', 1),
(169, '2022_11_12_160731_create_follow_user_table', 1),
(170, '2022_11_12_170058_add_hourly_old_rate_to_instructors_table', 1),
(171, '2022_11_14_084533_create_organizations_table', 1),
(172, '2022_11_15_120508_add_organigation_id_to_courses_table', 1),
(173, '2022_11_15_122138_add_organigation_id_to_instructor_certificates_table', 1),
(174, '2022_11_15_122314_add_organigation_id_to_instructor_awards_table', 1),
(175, '2022_11_16_122011_add_organigation_id_to_instructors_table', 1),
(176, '2022_11_16_184045_change_column_in_user_packages_table', 1),
(177, '2022_11_16_194601_add_organigation_id_to_students_table', 1),
(178, '2022_11_19_150640_create_organization_skill_table', 1),
(179, '2022_11_19_151659_change_column_in_tables', 1),
(180, '2022_11_21_154849_create_user_badges_table', 1),
(181, '2022_11_24_150320_add_soft_delete_in_users_table', 1),
(182, '2022_11_24_195705_add_private_mode_column_in_courses_table', 1),
(183, '2022_11_25_162623_change_column_in_instructors_table', 1),
(184, '2022_11_28_193527_add_is_subscription_enable_to_instructors_table', 1),
(185, '2022_11_29_184848_change_column_in_user_packages_table', 1),
(186, '2022_11_29_190107_add_is_default_column_in_packages_table', 1),
(187, '2022_12_09_153943_create_table_beneficiaries_table', 1),
(188, '2022_12_09_154915_add_benificiary_id_column_in_withdraws_table', 1),
(189, '2023_01_14_192049_update_menus_table', 1),
(190, '2023_05_07_154147_add_column_in_instructors_table', 1),
(191, '2023_05_08_115352_is_featured_in_courses_table', 1),
(192, '2023_05_08_122911_add_filed_in_homes_table', 1),
(193, '2023_05_14_072415_create_chats_table', 1),
(194, '2023_05_14_115545_create_refunds_table', 1),
(195, '2023_05_15_155921_add_column_in_transactions_table', 1),
(196, '2023_05_17_113730_add_receiver_id_in_cart_management_table', 1),
(197, '2023_05_17_113928_add_receiver_id_in_order_items_table', 1),
(198, '2023_05_24_115218_create_wallet_recharges_table', 1),
(199, '2023_05_24_115534_add_column_in_payments_table', 1),
(200, '2023_05_29_130753_create_generate_contents_table', 1),
(201, '2023_05_29_153039_create_open_a_i_prompts_table', 1),
(202, '2023_06_07_114213_change_special_promotion_tags_table', 1),
(203, '2023_07_17_152902_change_meta_tables', 2),
(215, '2023_08_13_131615_create_product_categories_table', 3),
(216, '2023_08_13_131620_change_products_table', 3),
(217, '2023_08_13_131630_create_product_tags_table', 3),
(218, '2023_08_13_131759_create_product_images_table', 3),
(219, '2023_08_13_132308_create_product_reviews_table', 3),
(220, '2023_08_13_134843_create_tag_products_table', 3),
(221, '2023_08_20_114637_add_column_in_homes_table', 4),
(222, '2023_08_20_180919_add_quantity_in_cart_managements', 5),
(223, '2023_08_21_163729_add_quantity_to_order_items', 6),
(224, '2023_08_22_131208_add_column_in_order_items_table', 7),
(225, '2023_08_23_164733_add_shipping_charge_to_cart_management_table', 8),
(227, '2023_09_03_190525_add_column_in_live_classes_table', 9),
(228, '2016_06_01_000001_create_oauth_auth_codes_table', 10),
(229, '2016_06_01_000002_create_oauth_access_tokens_table', 10),
(230, '2016_06_01_000003_create_oauth_refresh_tokens_table', 10),
(231, '2016_06_01_000004_create_oauth_clients_table', 10),
(232, '2016_06_01_000005_create_oauth_personal_access_clients_table', 10),
(233, '2024_04_01_094240_create_email_templates_table', 11);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `monthly_distribution_histories`
--

DROP TABLE IF EXISTS `monthly_distribution_histories`;
CREATE TABLE IF NOT EXISTS `monthly_distribution_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `month_year` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `total_subscription` int NOT NULL DEFAULT '0',
  `total_enroll_course` int NOT NULL DEFAULT '0',
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `admin_commission` decimal(12,2) NOT NULL DEFAULT '0.00',
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notice_boards`
--

DROP TABLE IF EXISTS `notice_boards`;
CREATE TABLE IF NOT EXISTS `notice_boards` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `topic` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `notice_boards_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notice_boards`
--

INSERT INTO `notice_boards` (`id`, `uuid`, `user_id`, `course_id`, `topic`, `details`, `created_at`, `updated_at`) VALUES
(1, 'eca01a69-cb5b-4a9b-9b1f-f0a363247fad', 2, 1, 'Topic for Notice Board', 'This is a description', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sender_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  `text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_seen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `user_type` tinyint NOT NULL DEFAULT '2' COMMENT '1=admin, 2=instructor, 3=student',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `notifications_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=1502 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `uuid`, `sender_id`, `user_id`, `text`, `target_url`, `is_seen`, `user_type`, `created_at`, `updated_at`) VALUES
(1466, 'a157ddd3-973d-4988-86be-e8a1159bb65e', 71, NULL, 'New organization request', 'https://training.indiaivf.in/admin/organizations/pending', 'yes', 1, '2025-01-15 00:41:16', '2025-01-15 04:39:07'),
(1467, '950efc79-f61d-4f9a-bce0-52dbbc91e6ab', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 02:49:13', '2025-01-15 04:39:07'),
(1468, '6605df6a-5262-4529-9867-174644481002', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 02:52:28', '2025-01-15 04:39:07'),
(1469, 'bae01be0-5925-43c4-b672-07b8ae7dd23d', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 02:59:32', '2025-01-15 04:39:07'),
(1470, 'd2e5b1d7-02c0-4273-84ca-f6e11d2726b7', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:01:29', '2025-01-15 04:39:07'),
(1471, 'fcda2b2c-94a5-4e55-b2f8-a386148d95ed', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:01:38', '2025-01-15 04:39:07'),
(1472, '52dc5b5f-bab4-4010-85d1-3bd285f3c349', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:03:56', '2025-01-15 04:39:07'),
(1473, 'fbafb160-8ab1-4791-8db6-6e1504d1dee9', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:04:34', '2025-01-15 04:39:07'),
(1474, 'cacc4230-e9ed-49e9-b210-333c31c11077', 1, 71, 'Course has been approved', 'https://training.indiaivf.in/course-details/IVF-Training-Programme-for-Doctors-2-Days', 'no', 2, '2025-01-15 03:05:27', '2025-01-15 03:05:27'),
(1475, '07bedcbb-202c-4e65-8845-1589af0617de', 1, 70, 'New course has been published', 'https://training.indiaivf.in/course-details/IVF-Training-Programme-for-Doctors-2-Days', 'no', 3, '2025-01-15 03:05:27', '2025-01-15 03:05:27'),
(1476, '217eb152-85b4-4dfe-a8f3-54a2181a4c0a', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:08:50', '2025-01-15 04:39:07'),
(1477, '771cc7f6-4ea3-4b3a-aaf5-2bd038c1a9cf', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:09:00', '2025-01-15 04:39:07'),
(1478, '575bc3ce-b046-4f13-a843-97ad7512e287', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:10:27', '2025-01-15 04:39:07'),
(1479, '8b2cbba0-1cb9-44bb-9903-f9739b5ac62d', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:10:57', '2025-01-15 04:39:07'),
(1480, 'a2094cc6-b8d0-49e6-8d51-4bff0cf94a06', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:11:47', '2025-01-15 04:39:07'),
(1481, '7558fc36-a219-49c4-90d9-e511fb824535', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:12:08', '2025-01-15 04:39:07'),
(1482, 'f94bb38e-9a40-454d-94ab-a3fefb5f2cc4', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:12:29', '2025-01-15 04:39:07'),
(1483, 'f9c7e4f6-07db-4bf9-8211-2f221218c9c7', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'yes', 1, '2025-01-15 03:13:49', '2025-01-15 04:39:07'),
(1484, '8797fac6-be99-4ddd-8c95-6d4a25613805', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:21:32', '2025-01-21 05:21:32'),
(1485, 'c464de05-9f51-4570-83c3-4fd1d0675a1d', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:23:33', '2025-01-21 05:23:33'),
(1486, '6aa41f5a-069b-4b85-b234-06d672be363f', 1, 71, 'Course has been approved', 'https://training.indiaivf.in/course-details/advanced-infertility-training-course', 'no', 2, '2025-01-21 05:24:55', '2025-01-21 05:24:55'),
(1487, '9cef07c8-d803-4101-ae69-7b1c89a69a8d', 1, 70, 'New course has been published', 'https://training.indiaivf.in/course-details/advanced-infertility-training-course', 'no', 3, '2025-01-21 05:24:55', '2025-01-21 05:24:55'),
(1488, 'ac36fc59-c40e-4517-a3f5-cbfdd35f0ad3', 1, 72, 'New course has been published', 'https://training.indiaivf.in/course-details/advanced-infertility-training-course', 'no', 3, '2025-01-21 05:24:55', '2025-01-21 05:24:55'),
(1489, '938291ba-b0ba-4cd7-8033-fc76f13d64a1', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:25:30', '2025-01-21 05:25:30'),
(1490, 'dc92bfb5-49c7-45b3-929d-9217813efbeb', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:25:38', '2025-01-21 05:25:38'),
(1491, '90559c5f-40f7-4b26-9317-a7e129cecfb7', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:27:03', '2025-01-21 05:27:03'),
(1492, 'fdc25bc9-84aa-40af-b243-4637ac1bc96d', 71, NULL, 'New lesson has been added', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-01-21 05:28:51', '2025-01-21 05:28:51'),
(1493, '4329a1d4-0aa8-493f-923e-1b5bcac5b9aa', 71, 72, 'New Live Class Added', 'https://training.indiaivf.in/student/my-course/Advanced-Infertility-Training-Course', 'no', 3, '2025-02-18 03:34:09', '2025-02-18 03:34:09'),
(1494, '8efef6d9-9b16-46b1-a2e9-1cb95419a430', 71, NULL, 'Course overview has been updated', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-02-18 03:36:43', '2025-02-18 03:36:43'),
(1495, 'c8ee85cb-fd50-41b6-8d8d-92fef595185d', 71, NULL, 'Course category has been updated', 'https://training.indiaivf.in/admin/course', 'no', 1, '2025-02-18 03:36:52', '2025-02-18 03:36:52'),
(1496, 'dced14e2-c430-442a-bc09-3e1950525c01', 1, 71, 'New student enrolled', 'https://training.indiaivf.in/instructor/all-enroll', 'no', 2, '2025-02-18 03:40:44', '2025-02-18 03:40:44'),
(1497, '7f46322e-7470-4c70-91e6-eb35adf91572', 1, NULL, 'Course has been sold', NULL, 'no', 1, '2025-02-18 03:40:44', '2025-02-18 03:40:44'),
(1498, 'fc65b71a-4779-417f-8312-9f70835e1ab6', 1, 72, 'New course enrolled by Admin', 'https://training.indiaivf.in/student/my-learning', 'no', 3, '2025-02-18 03:40:44', '2025-02-18 03:40:44'),
(1499, '21f619e4-3001-49a2-88ea-bf5a1aff5447', 71, 72, 'New Live Class Added', 'https://training.indiaivf.in/student/my-course/Advanced-Infertility-Training-Course', 'no', 3, '2025-02-18 03:43:58', '2025-02-18 03:43:58'),
(1500, '98a01506-d183-4470-8f73-3945c4ea443e', 71, 72, 'New Live Class Added', 'https://training.indiaivf.in/student/my-course/Advanced-Infertility-Training-Course', 'no', 3, '2025-02-18 03:45:10', '2025-02-18 03:45:10'),
(1501, 'caee853b-bb8d-4f8b-90fd-9729605e69b3', 71, 72, 'New Live Class Added', 'https://training.indiaivf.in/student/my-course/Advanced-Infertility-Training-Course', 'no', 3, '2025-02-18 03:49:19', '2025-02-18 03:49:19');

-- --------------------------------------------------------

--
-- Table structure for table `notification_email_templates`
--

DROP TABLE IF EXISTS `notification_email_templates`;
CREATE TABLE IF NOT EXISTS `notification_email_templates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `variables` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_email_templates`
--

INSERT INTO `notification_email_templates` (`id`, `category`, `slug`, `subject`, `body`, `variables`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Verify Email ', 'verify-email', 'Verify Your Email', '<div style=\"padding:20px;\">\r\n    <p>Hi ,<br>Thank you for creating a new account. Please verify your account</p><p><a href=\"{{LINK}}\" style=\"\">Click here and verify your account</a></p>\r\n    <p>{{USER_NAME}}</p>\r\n\r\n    \r\n    \r\n    \r\n    <p>\r\n        <b>The Zainik Team</b>\r\n    </p>\r\n</div>', '{{LINK}},{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:26:22'),
(2, 'Forget Password', 'forget-password', 'Forget Password', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">For a reset password, your verification code is {{VERIFICATION_CODE}}.</p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{VERIFICATION_CODE}},{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-01 22:39:55'),
(3, 'Instructor Request (Admin)', 'instructor-request-to-admin', 'Instructor Request', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new instructor has been requested to your site. Please review and approve that.<br><br>The checking URL is <a href=\"http://{{URL}}\" target=\"_blank\">Link</a>&nbsp;</p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{URL}},{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:28:57'),
(4, 'Organization Request (Admin)', 'organization-request-to-admin', 'Instructor Request', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new organization has been requested for your site. Please review and approve that.<br><br>The checking URL is <a href=\"http://{{URL}}\" target=\"_blank\">Link</a>&nbsp;</p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{URL}},{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:30:51'),
(5, 'New student enroll (Instructor)', 'new-student-enroll-to-instructor', 'New student enroll', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new student has been enrolled to your course {{COURSE_TITLE}}<br>The checking URL is <a href=\"http://{{URL}}\" target=\"_blank\">Link</a>&nbsp;</p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{URL}},{{USER_NAME}},{{COURSE_TITLE}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:31:55'),
(6, 'New student enroll (Admin)', 'new-student-enroll-to-admin', 'New student enroll', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new student has been enrolled to course {{COURSE_TITLE}}<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{COURSE_TITLE}}', 1, '2024-04-02 02:26:22', '2024-04-01 23:44:10'),
(7, 'Student enroll (Student)', 'new-student-enroll-to-student', 'You new enrolled in new course {{COURSE_TITLE}}', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have enrolled in new course named {{COURSE_TITLE}}<br>The checking URL is <a href=\"http://{{URL}}\" target=\"_blank\">Link</a> and enjoy your learning</p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{URL}},{{USER_NAME}},{{COURSE_TITLE}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:25:22'),
(8, 'Order Pending (Admin)', 'course-buy-pending-admin', 'Bank order has been pending #{{ORDER_NUMBER}}', '<div>\r\n    <h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">One student has placed an order using a bank payment.<br>Order Number: {{ORDER_NUMBER}}<br>Please verify and approve.&nbsp;<br><br>Checking link\'s <a href=\"http://{{URL}}\" target=\"_blank\">URL</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>\r\n</div>', '{{URL}},{{USER_NAME}},{{ORDER_NUMBER}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:59:30'),
(9, 'Order Pending (Student)', 'course-buy-pending-student', 'You order has been place as pending #{{ORDER_NUMBER}}', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your bank order has been pending. An admin will verify the payment and approve it.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{ORDER_NUMBER}}', 1, '2024-04-02 02:26:22', '2024-04-02 02:58:40'),
(10, 'Refund Request (Instructor/Organization)', 'instructor-refund-request', 'You have one refund request', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have one refund request; please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 03:42:53'),
(11, 'Subscription Purchase Pending (Admin)', 'subscription-purchase-pending-admin', 'Subscription Order Pending', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have one subscription order pending; please check and approved the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 03:53:45'),
(12, 'Subscription Purchase Complete (Admin)', 'subscription-purchase-complete-admin', 'Subscription Order Complete', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have got one subscription order; please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 03:56:45'),
(13, 'Subscription Purchase Complete (Student)', 'subscription-purchase-complete-student', 'Subscription Order Complete', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your subscription order has been completed.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 03:56:08'),
(14, 'Multi instructor request rejected (Instructor/Organization)', 'multi-instructor-request-rejected', 'Multi instructor request has been rejected by {{INSTRUCTOR_NAME}}', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">{{INSTRUCTOR_NAME}} has been rejected for your multi-instructor request.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{INSTRUCTOR_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:03:10'),
(15, 'Multi instructor request approved (Instructor/Organization)', 'multi-instructor-request-approved', 'Multi instructor request has been approved by {{INSTRUCTOR_NAME}}', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">{{INSTRUCTOR_NAME}} has been approved for your multi-instructor request.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{INSTRUCTOR_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:03:10'),
(16, 'Withdrawal Request (User)', 'withdrawal-request-to-user', 'You withdrawal request has been send to admin', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your withdrawal request has been pending. An admin will review and approve shortly. Please check the below link for latest status.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:17:07'),
(17, 'Withdrawal Request (Admin)', 'withdrawal-request-to-admin', 'You have one withdrawal request pending', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">One user has requested a withdrawal. Please review and approve the below link<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:15:51'),
(18, 'Wallet Recharge Completed (Admin)', 'wallet-recharge-complete-admin', 'Someone Recharge there wallet successfully', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Someone Recharge there wallet successfully. Please check the below link<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:28:25'),
(19, 'Wallet Recharge Pending for review (Admin)', 'wallet-recharge-pending-admin', 'Wallet recharge pending for approval', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">One user has requested a wallet recharge via bank. Please review and approved it from below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:27:41'),
(20, 'Wallet Recharge Completed (User)', 'wallet-recharge-complete-user', 'Wallet recharge has been completed', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your wallet recharge has been completed. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">LINK</a></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 21:29:12'),
(21, 'Refund Request Rejected (Student)', 'refund-request-rejected-student', 'Your refund request has been rejected', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your refund request has been rejected. Please check the feedback.<br><br>Feedback : {{FEEDBACK}}<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{FEEDBACK}}', 1, '2024-04-02 02:26:22', '2024-04-02 22:18:54'),
(22, 'Refund Request Approved (Student)', 'refund-request-accepted-student', 'Your refund request has been accpeted', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your refund request has been approved.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 22:15:38'),
(23, 'New notice created (Student)', 'new-notice-created-student', 'New notice has been published', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new notice has been created. Please check that<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 22:34:11'),
(24, 'Consultation booking cancel (Student)', 'consultation-booking-cancel-student', 'Your consultation booking has been cancelled', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your consultation booking has been cancelled. Please check the below link.<br>Reason for canceling the booking : {{FEEDBACK}}<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}},{{FEEDBACK}}', 1, '2024-04-02 02:26:22', '2024-04-02 22:40:20'),
(25, 'Live Class Added (Student)', 'live-class-added-student', 'New Live Class Added', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"></p><p style=\"\">A new live class has been added; please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 22:47:06'),
(26, 'Product Order Status Change (Student)', 'product-order-status-change-student', 'Product order status has been changed', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your product order status has been changed. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:12:09'),
(27, 'Product Approved  (Instructor)', 'product-approved-instructor', 'Your product approved', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your product has been approved. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:16:55'),
(28, 'Product Order Aprpoved (Student)', 'product-order-approved-student', 'Your product order via bank has been approved', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your product order via bank has been approved. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:45:42'),
(29, 'Product Order Aprpoved (Instructor)', 'product-order-approved-instrcutor', 'You have got new product order', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have got new product order. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:45:03'),
(30, 'Product Order Cancelled (Student)', 'product-order-cancelled-student', 'Your product order has been cancelled', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your product order via bank status has been cancelled. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:46:17'),
(31, 'Course Order Approved (Student)', 'course-order-approved-student', 'Your course order has been approved', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your course order via bank has been approved. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:48:33'),
(32, 'Course Order Approved (Instructor)', 'course-order-approved-instructor', 'You have got new course order', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have got a new product order. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:46:59'),
(33, 'Course Order Cancelled (Student)', 'course-order-cancelled-student', 'Your course order has been cancelled', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your course order via bank has been cancelled. Please check the below link.<br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:48:10'),
(34, 'Affiliate request approved (Student)', 'affiliate-request-approved', 'Your affiliate request has been approved', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your affiliate request has been&nbsp; approved.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:58:41'),
(35, 'Affiliate request rejected (Student)', 'affiliate-request-rejected', 'Your affiliate request has been rejected', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your affiliate request has been rejected.<br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}}', 1, '2024-04-02 02:26:22', '2024-04-02 23:57:53'),
(36, 'Subscription Payout Distributed (Student)', 'subscription-payout-deposited', 'Monthly Subscription payout deposited', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A monthly subscription payout has been distributed. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 01:30:03'),
(37, 'New course published (Student)', 'new-course-approved-student', 'New course published', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new course has been published. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 01:42:57'),
(38, 'New course approved (Instructor/Organization)', 'new-course-approved-instructor', 'New course approved', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Your new course has been published. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 01:41:07'),
(39, 'New lesson added (Student)', 'new-lesson-added-student', 'New lesson added', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">A new lesson has been added. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 01:48:49'),
(40, 'Course lesson updated (Student)', 'new-lesson-updated-student', 'Course lesson updated', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">Course lesson has been updated. Please check the below link.<br><br><a href=\"http://{{LINK}}\" target=\"_blank\">Link</a><br></p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 01:49:27'),
(41, 'Multi instructor request', 'multi-instructor-request', 'You have request for become instructor', '<h4 style=\"\"><p style=\"\"><b style=\"\">Hi ,<br></b></p><p style=\"\"><b>{{USER_NAME}}</b></p><p style=\"\">You have request for become instructor. Check the below link and accept the request.</p><p></p></h4><p>\r\n        <b style=\"\">The Zainiklab Team</b>\r\n    </p>', '{{USER_NAME}},{{LINK}}', 1, '2024-04-02 02:26:22', '2024-04-03 02:06:16');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

DROP TABLE IF EXISTS `oauth_access_tokens`;
CREATE TABLE IF NOT EXISTS `oauth_access_tokens` (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scopes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_access_tokens_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

DROP TABLE IF EXISTS `oauth_auth_codes`;
CREATE TABLE IF NOT EXISTS `oauth_auth_codes` (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `client_id` bigint UNSIGNED NOT NULL,
  `scopes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_auth_codes_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

DROP TABLE IF EXISTS `oauth_clients`;
CREATE TABLE IF NOT EXISTS `oauth_clients` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `redirect` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_clients_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

DROP TABLE IF EXISTS `oauth_personal_access_clients`;
CREATE TABLE IF NOT EXISTS `oauth_personal_access_clients` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `client_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

DROP TABLE IF EXISTS `oauth_refresh_tokens`;
CREATE TABLE IF NOT EXISTS `oauth_refresh_tokens` (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `access_token_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `open_a_i_prompts`
--

DROP TABLE IF EXISTS `open_a_i_prompts`;
CREATE TABLE IF NOT EXISTS `open_a_i_prompts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `is_image` tinyint NOT NULL DEFAULT '0',
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `order_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_total` decimal(8,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(8,2) NOT NULL DEFAULT '0.00',
  `shipping_cost` decimal(8,2) NOT NULL DEFAULT '0.00',
  `tax` decimal(8,2) NOT NULL DEFAULT '0.00',
  `platform_charge` decimal(8,2) NOT NULL DEFAULT '0.00',
  `current_currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grand_total` decimal(8,2) NOT NULL DEFAULT '0.00',
  `payment_currency` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `conversion_rate` decimal(28,8) DEFAULT '0.00000000',
  `grand_total_with_conversation_rate` decimal(28,8) DEFAULT '0.00000000',
  `payment_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paystack_reference_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_by` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_slip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_id` bigint UNSIGNED DEFAULT NULL,
  `customer_comment` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payment_status` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'due' COMMENT 'paid, due, free',
  `delivery_status` tinyint NOT NULL DEFAULT '0' COMMENT '0=pending, 1=complete',
  `created_by_type` tinyint DEFAULT '1' COMMENT '1=student, 2=admin',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `error_msg` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `uuid`, `user_id`, `order_number`, `sub_total`, `discount`, `shipping_cost`, `tax`, `platform_charge`, `current_currency`, `grand_total`, `payment_currency`, `conversion_rate`, `grand_total_with_conversation_rate`, `payment_method`, `paystack_reference_number`, `deposit_by`, `deposit_slip`, `bank_id`, `customer_comment`, `payment_status`, `delivery_status`, `created_by_type`, `created_by`, `created_at`, `updated_at`, `error_msg`, `payment_id`) VALUES
(82, '5092c529-301d-40e7-9bd7-c31d342784be', 72, '983794', 25000.00, 0.00, 0.00, 0.00, 500.00, 'USD', 25500.00, 'INR', 78.04000000, 1990020.00000000, 'razorpay', NULL, NULL, NULL, NULL, NULL, 'due', 0, 1, 72, '2025-01-15 03:18:52', '2025-01-15 03:18:52', NULL, NULL),
(83, '892c6e05-3745-4e4d-9b44-c21ef3b79213', 72, '868603', 25000.00, 0.00, 0.00, 0.00, 500.00, 'USD', 25500.00, 'INR', 78.04000000, 1990020.00000000, 'razorpay', NULL, NULL, NULL, NULL, NULL, 'due', 0, 1, 72, '2025-01-15 03:19:08', '2025-01-15 03:19:08', NULL, NULL),
(84, '030e4558-3bf5-46b9-8554-7e02c4f957a2', 72, '895170', 25000.00, 0.00, 0.00, 0.00, 500.00, 'INR', 25500.00, 'INR', 78.04000000, 1990020.00000000, 'razorpay', NULL, NULL, NULL, NULL, NULL, 'due', 0, 1, 72, '2025-01-15 03:32:02', '2025-01-15 03:32:02', NULL, NULL),
(85, 'cc81d885-9fa1-46f0-ae08-fa99e479c0c9', 72, '887920', 25000.00, 0.00, 0.00, 0.00, 500.00, 'INR', 25500.00, 'INR', 1.00000000, 25500.00000000, 'razorpay', NULL, NULL, NULL, NULL, NULL, 'due', 0, 1, 72, '2025-01-15 03:33:14', '2025-01-15 03:33:15', NULL, 'plink_Pjf9WhBENuY5ai'),
(86, '5258850e-6f67-4e35-a895-ed3cd1af2780', 72, '489197', 0.00, 0.00, 0.00, 0.00, 0.00, NULL, 0.00, NULL, 0.00000000, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, 'free', 0, 1, 72, '2025-01-21 05:46:00', '2025-01-21 05:46:00', NULL, NULL),
(87, 'd374a68c-b998-4cd2-9fc5-8fd6899b04e1', 72, '665138', 0.00, 0.00, 0.00, 0.00, 0.00, NULL, 0.00, NULL, 0.00000000, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, 'free', 0, 2, 1, '2025-02-18 03:40:44', '2025-02-18 03:40:44', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_billing_addresses`
--

DROP TABLE IF EXISTS `order_billing_addresses`;
CREATE TABLE IF NOT EXISTS `order_billing_addresses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `country_id` bigint DEFAULT NULL,
  `state_id` bigint DEFAULT NULL,
  `city_id` bigint DEFAULT NULL,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `street_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `set_as_shipping_address` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `receiver_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `owner_user_id` bigint DEFAULT NULL,
  `bundle_id` bigint UNSIGNED DEFAULT NULL,
  `course_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `quantity` int UNSIGNED NOT NULL DEFAULT '0',
  `consultation_slot_id` bigint UNSIGNED DEFAULT NULL,
  `consultation_date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` int NOT NULL DEFAULT '1',
  `unit_price` decimal(8,2) NOT NULL DEFAULT '0.00',
  `admin_commission` decimal(8,2) NOT NULL DEFAULT '0.00',
  `owner_balance` decimal(8,2) NOT NULL DEFAULT '0.00',
  `sell_commission` int NOT NULL DEFAULT '0' COMMENT 'How much percentage get admin and calculate in admin_commission',
  `type` tinyint NOT NULL DEFAULT '1' COMMENT '1=course, 2=product',
  `delivery_status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `user_id`, `receiver_info`, `owner_user_id`, `bundle_id`, `course_id`, `product_id`, `quantity`, `consultation_slot_id`, `consultation_date`, `unit`, `unit_price`, `admin_commission`, `owner_balance`, `sell_commission`, `type`, `delivery_status`, `created_at`, `updated_at`) VALUES
(94, 82, 72, '[]', 71, NULL, 40, NULL, 0, NULL, NULL, 1, 25000.00, 0.00, 25000.00, 0, 1, 0, '2025-01-15 03:18:52', '2025-01-15 03:18:52'),
(95, 83, 72, '[]', 71, NULL, 40, NULL, 0, NULL, NULL, 1, 25000.00, 0.00, 25000.00, 0, 1, 0, '2025-01-15 03:19:08', '2025-01-15 03:19:08'),
(96, 84, 72, '[]', 71, NULL, 40, NULL, 0, NULL, NULL, 1, 25000.00, 0.00, 25000.00, 0, 1, 0, '2025-01-15 03:32:02', '2025-01-15 03:32:02'),
(97, 85, 72, '[]', 71, NULL, 40, NULL, 0, NULL, NULL, 1, 25000.00, 0.00, 25000.00, 0, 1, 0, '2025-01-15 03:33:14', '2025-01-15 03:33:14'),
(98, 86, 72, NULL, 71, NULL, 41, NULL, 0, NULL, NULL, 1, 0.00, 0.00, 0.00, 0, 1, 0, '2025-01-21 05:46:00', '2025-01-21 05:46:00'),
(99, 87, 72, NULL, 71, NULL, 40, NULL, 0, NULL, NULL, 1, 0.00, 0.00, 0.00, 0, 1, 0, '2025-02-18 03:40:44', '2025-02-18 03:40:44');

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

DROP TABLE IF EXISTS `organizations`;
CREATE TABLE IF NOT EXISTS `organizations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `country_id` bigint UNSIGNED DEFAULT NULL,
  `province_id` bigint UNSIGNED DEFAULT NULL,
  `state_id` bigint UNSIGNED DEFAULT NULL,
  `city_id` bigint UNSIGNED DEFAULT NULL,
  `first_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `professional_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consultancy_area` tinyint NOT NULL DEFAULT '3',
  `about_me` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `gender` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_link` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_private` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `remove_from_web_search` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `auto_content_approval` tinyint NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=pending, 1=approved, 2=blocked',
  `is_subscription_enable` tinyint DEFAULT '0',
  `is_offline` tinyint NOT NULL DEFAULT '0' COMMENT 'offline status',
  `offline_message` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT 'offline message',
  `consultation_available` tinyint NOT NULL DEFAULT '0' COMMENT '1=yes, 0=no',
  `hourly_rate` int DEFAULT '0',
  `hourly_old_rate` decimal(8,2) DEFAULT NULL,
  `available_type` tinyint NOT NULL DEFAULT '3' COMMENT '1=In-person, 0=Online, 3=Both',
  `cv_file` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cv_filename` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level_id` bigint UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `organizations_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_skill`
--

DROP TABLE IF EXISTS `organization_skill`;
CREATE TABLE IF NOT EXISTS `organization_skill` (
  `organization_id` bigint UNSIGNED NOT NULL,
  `skill_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `our_histories`
--

DROP TABLE IF EXISTS `our_histories`;
CREATE TABLE IF NOT EXISTS `our_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `year` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `our_histories`
--

INSERT INTO `our_histories` (`id`, `year`, `title`, `subtitle`, `created_at`, `updated_at`) VALUES
(1, '1998', 'Mere tranquil existence', 'Possession of my entire soul, like these sweet mornings of spring which I enjoy with my whole heart am alone', NULL, NULL),
(2, '1998', 'Incapable of drawing', 'Exquisite sense of mere tranquil existence that I neglect my talents add should be incapable of drawing', NULL, NULL),
(3, '1998', 'Foliage access trees', 'Serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with my', NULL, NULL),
(4, '1998', 'Among grass trickling', 'Should be incapable of drawing a single stroke at the present moment; and yet I feel that I never', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

DROP TABLE IF EXISTS `packages`;
CREATE TABLE IF NOT EXISTS `packages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `package_type` enum('1','2','3') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '1=subscription, 2=instructor saas, 3=organization saas',
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `discounted_monthly_price` decimal(12,2) NOT NULL,
  `monthly_price` decimal(12,2) NOT NULL,
  `discounted_yearly_price` decimal(12,2) NOT NULL,
  `yearly_price` decimal(12,2) NOT NULL,
  `icon` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `student` int NOT NULL DEFAULT '0',
  `instructor` int NOT NULL DEFAULT '0',
  `course` int NOT NULL DEFAULT '0',
  `consultancy` int NOT NULL DEFAULT '0',
  `subscription_course` int NOT NULL DEFAULT '0',
  `bundle_course` int NOT NULL DEFAULT '0',
  `product` int NOT NULL DEFAULT '0',
  `device` int NOT NULL DEFAULT '0',
  `admin_commission` int NOT NULL DEFAULT '0',
  `in_home` tinyint NOT NULL DEFAULT '1',
  `recommended` tinyint NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '1',
  `is_default` tinyint NOT NULL DEFAULT '0',
  `order` int NOT NULL DEFAULT '1',
  `user_id` bigint UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `packages_uuid_unique` (`uuid`),
  UNIQUE KEY `packages_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `uuid`, `package_type`, `title`, `slug`, `description`, `discounted_monthly_price`, `monthly_price`, `discounted_yearly_price`, `yearly_price`, `icon`, `student`, `instructor`, `course`, `consultancy`, `subscription_course`, `bundle_course`, `product`, `device`, `admin_commission`, `in_home`, `recommended`, `status`, `is_default`, `order`, `user_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '4ec8c672-7d46-43e8-9a3b-dded2a43d721', '1', 'Starter', 'starter-966323', NULL, 0.00, 0.00, 0.00, 0.00, 'frontend/assets/img/package_icon.png', 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 1, 1, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(2, '48539274-e5ef-423c-bbc1-626816ac2616', '2', 'Starter', 'starter-696394', NULL, 0.00, 0.00, 0.00, 0.00, 'frontend/assets/img/package_icon.png', 0, 0, 5, 10, 1, 1, 0, 1, 20, 1, 0, 1, 1, 1, 1, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(3, 'b367e4bf-b519-40fb-8e2b-f9fa1c19089b', '3', 'Starter', 'starter-813043', NULL, 0.00, 0.00, 0.00, 0.00, 'frontend/assets/img/package_icon.png', 5, 2, 5, 10, 1, 1, 0, 1, 20, 1, 0, 1, 1, 1, 1, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
CREATE TABLE IF NOT EXISTS `pages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `en_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `en_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pages_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE IF NOT EXISTS `payments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `type` tinyint NOT NULL DEFAULT '1',
  `order_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_total` decimal(8,2) NOT NULL DEFAULT '0.00',
  `tax` decimal(8,2) NOT NULL DEFAULT '0.00',
  `payment_currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform_charge` decimal(8,2) NOT NULL DEFAULT '0.00',
  `conversion_rate` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `grand_total_with_conversation_rate` decimal(28,8) NOT NULL DEFAULT '0.00000000',
  `deposit_by` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_slip` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_id` bigint UNSIGNED DEFAULT NULL,
  `grand_total` decimal(8,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payment_status` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'due' COMMENT 'paid, due, free, pending, cancelled',
  `created_by_type` tinyint DEFAULT '1' COMMENT '1=student, 2=instructor',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payments_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'manage_course', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'pending_course', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'hold_course', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'approved_course', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, 'all_course', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'manage_course_reference', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'manage_course_category', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, 'manage_course_subcategory', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(9, 'manage_course_tag', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(10, 'manage_course_language', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(11, 'manage_course_difficulty_level', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(12, 'manage_instructor', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(13, 'pending_instructor', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(14, 'approved_instructor', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(15, 'all_instructor', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(16, 'add_instructor', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(17, 'manage_student', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(18, 'manage_coupon', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(19, 'manage_promotion', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(20, 'manage_blog', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(21, 'payout', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(22, 'finance', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(23, 'manage_certificate', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(24, 'ranking_level', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(25, 'manage_language', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(26, 'account_setting', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(27, 'support_ticket', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(28, 'manage_contact', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(29, 'application_setting', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(30, 'global_setting', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(31, 'home_setting', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(32, 'mail_configuration', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(33, 'payment_option', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(34, 'content_setting', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(35, 'user_management', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(36, 'manage_affiliate', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(37, 'manage_subscriptions', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(38, 'manage_saas', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(39, 'manage_organization', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(40, 'pending_organization', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(41, 'approved_organization', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(42, 'all_organization', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(43, 'add_organization', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(44, 'skill', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(45, 'distribute_subscription', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(46, 'manage_version_update', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(47, 'manage_wallet_recharge', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(48, 'page_management', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(49, 'menu_management', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(50, 'policy_management', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(51, 'forum_management', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(52, 'email_notification_template', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(53, 'product_module_product', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(54, 'product_module_tag', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19'),
(55, 'product_module_category', 'web', '2022-11-30 21:18:19', '2022-11-30 21:18:19');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `policies`
--

DROP TABLE IF EXISTS `policies`;
CREATE TABLE IF NOT EXISTS `policies` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` tinyint NOT NULL COMMENT '1=privacy, 2=cookie',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` tinyint NOT NULL DEFAULT '1',
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_category_id` bigint UNSIGNED NOT NULL,
  `old_price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `discount_percentage` decimal(12,2) NOT NULL DEFAULT '0.00',
  `current_price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `quantity` int NOT NULL DEFAULT '0',
  `shipping_charge` decimal(12,2) NOT NULL DEFAULT '0.00',
  `average_review` decimal(8,2) NOT NULL DEFAULT '0.00',
  `thumbnail` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `main_file` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_1` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_2` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_3` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_4` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_return` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `additional_information` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `user_id` bigint UNSIGNED NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_feature` tinyint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
CREATE TABLE IF NOT EXISTS `product_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_feature` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
CREATE TABLE IF NOT EXISTS `product_images` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

DROP TABLE IF EXISTS `product_reviews`;
CREATE TABLE IF NOT EXISTS `product_reviews` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `rating` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_tags`
--

DROP TABLE IF EXISTS `product_tags`;
CREATE TABLE IF NOT EXISTS `product_tags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
CREATE TABLE IF NOT EXISTS `promotions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `end_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `percentage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 0=deactivated',
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promotions_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotion_courses`
--

DROP TABLE IF EXISTS `promotion_courses`;
CREATE TABLE IF NOT EXISTS `promotion_courses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `promotion_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
CREATE TABLE IF NOT EXISTS `questions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `exam_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `questions_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `uuid`, `user_id`, `exam_id`, `name`, `created_at`, `updated_at`) VALUES
(23, '3d9c42ab-17fc-4e69-ba6d-350779f5f21d', 71, 14, 'Priya scored an average of 76 on her first three tests of the year. What would she have to score on the fourth test to have an average of 81 on these four tests?', '2025-01-21 05:32:24', '2025-01-21 05:32:24'),
(24, '65b85ab7-bc7c-446f-b252-213cb085ff5e', 71, 14, 'Through how many degrees does the minute hand of a clock turn in the time interval from 9:34 A.M. to 10:02 A.M. on the same morning?', '2025-01-21 05:41:42', '2025-01-21 05:41:42'),
(25, '30c0726c-fec4-4db0-bdd9-078297416441', 71, 14, 'A pencil and a pen together cost Rs 260. The pen costs Rs. 200 more than the pencil. How much does the pencil cost?', '2025-01-21 05:42:14', '2025-01-21 05:42:14'),
(26, '002f1e0e-0397-4da5-a0c1-7fda11ff8d41', 71, 14, 'If today is Sunday, what day of the week will it be 4400 days from today?', '2025-01-21 05:42:49', '2025-01-21 05:42:49');

-- --------------------------------------------------------

--
-- Table structure for table `question_options`
--

DROP TABLE IF EXISTS `question_options`;
CREATE TABLE IF NOT EXISTS `question_options` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `question_id` bigint NOT NULL,
  `question_option_id` bigint DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_correct_answer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no' COMMENT 'yes, no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `question_options_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_options`
--

INSERT INTO `question_options` (`id`, `uuid`, `user_id`, `question_id`, `question_option_id`, `name`, `is_correct_answer`, `created_at`, `updated_at`) VALUES
(63, 'bfc78c9c-e2c2-466b-93c7-2966e5e5cf5c', 71, 23, NULL, '86', 'no', '2025-01-21 05:32:24', '2025-01-21 05:32:24'),
(64, '98a885f3-e399-4fe6-a902-18ec5b065dac', 71, 23, NULL, '78', 'no', '2025-01-21 05:32:24', '2025-01-21 05:32:24'),
(65, '7f3ae89f-5888-4a83-b2bd-2fcb12c20b52', 71, 23, NULL, '90', 'no', '2025-01-21 05:32:24', '2025-01-21 05:32:24'),
(66, '1f406ee1-0661-48eb-8497-8194a3eaca03', 71, 23, NULL, '96', 'yes', '2025-01-21 05:32:24', '2025-01-21 05:32:24'),
(67, '10ef7a40-8c79-4e65-be8e-04ccb993dfa4', 71, 24, NULL, '160', 'no', '2025-01-21 05:41:42', '2025-01-21 05:41:42'),
(68, 'c4433d3e-bcf6-46ca-a703-ea1b75081aad', 71, 24, NULL, '168', 'yes', '2025-01-21 05:41:42', '2025-01-21 05:41:42'),
(69, '760e0167-0faa-4523-98f6-6eee58b5860e', 71, 24, NULL, '178', 'no', '2025-01-21 05:41:42', '2025-01-21 05:41:42'),
(70, '3c451027-1d7f-4da7-83e8-3b840bb3d01b', 71, 24, NULL, '180', 'no', '2025-01-21 05:41:42', '2025-01-21 05:41:42'),
(71, '658824d7-d4bb-4ab4-8fd2-e1479861d855', 71, 25, NULL, '10', 'no', '2025-01-21 05:42:14', '2025-01-21 05:42:14'),
(72, '78009323-8377-4660-acd9-fecb7a5755fb', 71, 25, NULL, '20', 'no', '2025-01-21 05:42:14', '2025-01-21 05:42:14'),
(73, '112c368f-eec2-4909-82ac-98b6c34dba40', 71, 25, NULL, '60', 'no', '2025-01-21 05:42:14', '2025-01-21 05:42:14'),
(74, '11ba7a91-a458-494a-a4e8-96e88de68dad', 71, 25, NULL, '30', 'yes', '2025-01-21 05:42:14', '2025-01-21 05:42:14'),
(75, '0bde2ebd-2d40-4825-bf6e-ee1e578f7669', 71, 26, NULL, 'Sunday', 'no', '2025-01-21 05:42:49', '2025-01-21 05:42:49'),
(76, '1ccade7f-a114-4c72-9047-7171baf88e40', 71, 26, NULL, 'Monday', 'no', '2025-01-21 05:42:49', '2025-01-21 05:42:49'),
(77, '0b3f500e-f859-454d-a88a-09658d19906e', 71, 26, NULL, 'Wednesday', 'no', '2025-01-21 05:42:49', '2025-01-21 05:42:49'),
(78, '2c1b4ca9-c88a-486d-bb75-ec61ed749e08', 71, 26, NULL, 'Thursday', 'yes', '2025-01-21 05:42:49', '2025-01-21 05:42:49');

-- --------------------------------------------------------

--
-- Table structure for table `ranking_levels`
--

DROP TABLE IF EXISTS `ranking_levels`;
CREATE TABLE IF NOT EXISTS `ranking_levels` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` tinyint DEFAULT NULL,
  `from` decimal(10,2) DEFAULT '0.00',
  `to` decimal(10,2) DEFAULT '0.00',
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `badge_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `earning` int DEFAULT NULL,
  `student` int DEFAULT NULL,
  `serial_no` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ranking_levels_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ranking_levels`
--

INSERT INTO `ranking_levels` (`id`, `uuid`, `name`, `type`, `from`, `to`, `description`, `badge_image`, `earning`, `student`, `serial_no`, `created_at`, `updated_at`) VALUES
(1, '9a7537f0-581a-4227-9ff6-d641fec2e44a', '1 Years of Membership', 1, 0.00, 365.00, '1 Years of Membership', 'frontend/assets/img/ranking_badges/membership_1.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(2, 'b3152dec-79d6-49e8-b9ea-7d86d9a21f11', 'Author Level 1', 2, 0.00, 365.00, 'Author Level 1', 'frontend/assets/img/ranking_badges/rank_1.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(3, 'c90ca6ff-54c8-40ef-9fc3-4d93a85df344', '0 to 5 Course', 3, 0.00, 5.00, '0 to 5 Course', 'frontend/assets/img/ranking_badges/course_1.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(4, 'c28eea7b-2f8f-43d8-9434-07b7cd475d59', '0 to 10 Student', 4, 0.00, 10.00, '0 to 10 Student', 'frontend/assets/img/ranking_badges/student_1.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(5, '3a5f47a4-8dcc-479d-9f69-67d9231fee27', '0 to 10 Sold', 5, 0.00, 10.00, '0 to 10 Sold', 'frontend/assets/img/ranking_badges/sale_1.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(6, '0297f8b2-ef42-44ca-b459-698005154046', '2 Years of Membership', 1, 366.00, 731.00, '2 Years of Membership', 'frontend/assets/img/ranking_badges/membership_2.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(7, '12c02b42-e33a-4deb-a99d-3a4d5b3bdeb6', 'Author Level 2', 2, 366.00, 1096.00, 'Author Level 2', 'frontend/assets/img/ranking_badges/rank_2.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(8, 'bc720110-2d17-436e-8988-cb629fa9c5ab', '6 to 16 Course', 3, 6.00, 16.00, '6 to 16 Course', 'frontend/assets/img/ranking_badges/course_2.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(9, 'a1ff60d7-1f79-4f89-bad3-908368038283', '11 to 31 Student', 4, 11.00, 31.00, '11 to 31 Student', 'frontend/assets/img/ranking_badges/student_2.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(10, '578a889c-0dca-4960-8378-c8eebab75e97', '11 to 31 Sold', 5, 11.00, 31.00, '11 to 31 Sold', 'frontend/assets/img/ranking_badges/sale_2.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(11, '99786c82-1557-456f-abe6-fe6fae6cf5b7', '3 Years of Membership', 1, 732.00, 1097.00, '3 Years of Membership', 'frontend/assets/img/ranking_badges/membership_3.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(12, '2e925e84-4039-419c-be8e-8c8cca77de78', 'Author Level 3', 2, 1097.00, 2192.00, 'Author Level 3', 'frontend/assets/img/ranking_badges/rank_3.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(13, '0e39ae42-d219-4a7e-af3d-9cb652591ba0', '17 to 32 Course', 3, 17.00, 32.00, '17 to 32 Course', 'frontend/assets/img/ranking_badges/course_3.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(14, '54bc597b-5555-41f0-9795-f11b130666c6', '32 to 62 Student', 4, 32.00, 62.00, '32 to 62 Student', 'frontend/assets/img/ranking_badges/student_3.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(15, '467a09ba-3efc-4de8-a4b1-42ccdaf245fa', '32 to 62 Sold', 5, 32.00, 62.00, '32 to 62 Sold', 'frontend/assets/img/ranking_badges/sale_3.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(16, 'bc4d0595-ae9d-456c-b45e-19b4d94d835d', '4 Years of Membership', 1, 1098.00, 1463.00, '4 Years of Membership', 'frontend/assets/img/ranking_badges/membership_4.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(17, 'd6b95157-61a9-4676-ad78-311491ba7968', 'Author Level 4', 2, 2193.00, 3653.00, 'Author Level 4', 'frontend/assets/img/ranking_badges/rank_4.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(18, '9113cc9f-1e30-4af8-8621-67313f8c0b15', '33 to 53 Course', 3, 33.00, 53.00, '33 to 53 Course', 'frontend/assets/img/ranking_badges/course_4.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(19, '1379b683-63ad-4ddc-93b6-67d8679ec535', '63 to 103 Student', 4, 63.00, 103.00, '63 to 103 Student', 'frontend/assets/img/ranking_badges/student_4.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(20, '452d0645-4baf-482f-8211-84e35dfce809', '63 to 103 Sold', 5, 63.00, 103.00, '63 to 103 Sold', 'frontend/assets/img/ranking_badges/sale_4.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(21, '3bc3bf00-5042-4997-9807-45ab475a4c6c', '5 Years of Membership', 1, 1464.00, 5114.00, '5 Years of Membership', 'frontend/assets/img/ranking_badges/membership_5.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(22, '2bc790fc-498e-4c0e-a459-27faaa5f157c', 'Author Level 5', 2, 3654.00, 5479.00, 'Author Level 5', 'frontend/assets/img/ranking_badges/rank_5.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(23, '4f44e662-ff69-4b44-81d3-bc0ae337163d', '54 to 79 Course', 3, 54.00, 79.00, '54 to 79 Course', 'frontend/assets/img/ranking_badges/course_5.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(24, '07da9daa-cacb-4d6b-a760-dc8fd47b26fe', '104 to 154 Student', 4, 104.00, 154.00, '104 to 154 Student', 'frontend/assets/img/ranking_badges/student_5.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34'),
(25, 'f88eb0be-aab3-47d7-9505-ba0e5ab8c8d1', '104 to 154 Sold', 5, 104.00, 154.00, '104 to 154 Sold', 'frontend/assets/img/ranking_badges/sale_5.png', NULL, NULL, NULL, '2022-12-04 17:05:34', '2022-12-04 17:05:34');

-- --------------------------------------------------------

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
CREATE TABLE IF NOT EXISTS `refunds` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `enrollment_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `instructor_user_id` bigint UNSIGNED NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
CREATE TABLE IF NOT EXISTS `reviews` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `rating` int DEFAULT NULL,
  `comment` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'web', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1);

-- --------------------------------------------------------

--
-- Table structure for table `scorm`
--

DROP TABLE IF EXISTS `scorm`;
CREATE TABLE IF NOT EXISTS `scorm` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `resource_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource_id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `origin_file` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration_in_second` double NOT NULL DEFAULT '0',
  `ratio` double DEFAULT NULL,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `identifier` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entry_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scorm_resource_type_resource_id_index` (`resource_type`,`resource_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scorm_sco`
--

DROP TABLE IF EXISTS `scorm_sco`;
CREATE TABLE IF NOT EXISTS `scorm_sco` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `scorm_id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sco_parent_id` bigint UNSIGNED DEFAULT NULL,
  `entry_url` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `identifier` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `visible` tinyint NOT NULL,
  `sco_parameters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `launch_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `max_time_allowed` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_limit_action` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `block` tinyint NOT NULL,
  `score_int` int DEFAULT NULL,
  `score_decimal` decimal(10,7) DEFAULT NULL,
  `completion_threshold` decimal(10,7) DEFAULT NULL,
  `prerequisites` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scorm_sco_scorm_id_foreign` (`scorm_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `scorm_sco_tracking`
--

DROP TABLE IF EXISTS `scorm_sco_tracking`;
CREATE TABLE IF NOT EXISTS `scorm_sco_tracking` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `sco_id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `progression` double NOT NULL,
  `score_raw` int DEFAULT NULL,
  `score_min` int DEFAULT NULL,
  `score_max` int DEFAULT NULL,
  `score_scaled` decimal(10,7) DEFAULT NULL,
  `lesson_status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completion_status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `session_time` int DEFAULT NULL,
  `total_time_int` int DEFAULT NULL,
  `total_time_string` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entry` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suspend_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `credit` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `exit_mode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lesson_location` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lesson_mode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_locked` tinyint DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'json_array',
  `latest_date` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scorm_sco_tracking_user_id_foreign` (`user_id`),
  KEY `scorm_sco_tracking_sco_id_foreign` (`sco_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `option_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=404 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `option_key`, `option_value`, `created_at`, `updated_at`) VALUES
(1, 'app_name', 'India IVF Clinic', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(2, 'app_email', 'admin@mail.com', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(3, 'app_contact_number', '9876543210', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(4, 'app_location', 'India', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(5, 'app_date_format', 'd/m/Y', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'app_timezone', 'Asia/Dhaka', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'allow_preloader', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, 'app_preloader', 'uploads/setting/1736757442-JGq1K6KeKH.png', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(9, 'app_logo', 'uploads/setting/1736757442-x48DV59m1N.png', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(10, 'app_fav_icon', 'uploads/setting/1736757442-RPHX4eJ6od.png', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(11, 'app_copyright', '© 2025 India IVF Clinic. All Rights Reserved.', '2022-12-04 17:05:33', '2025-01-15 03:20:23'),
(12, 'app_developed', 'India IVF Clinic', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(13, 'og_title', 'LMSZAI - Learning Management System', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(14, 'og_description', 'Learning Management System', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(15, 'zoom_status', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(16, 'bbb_status', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(17, 'jitsi_status', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(18, 'jitsi_server_base_url', 'https://meet.jit.si/', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(19, 'registration_email_verification', '0', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(20, 'footer_quote', 'Mere tranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(21, 'paystack_currency', 'NGN', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(22, 'paystack_conversion_rate', '420', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(23, 'paystack_status', '0', '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(24, 'PAYSTACK_PUBLIC_KEY', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(25, 'PAYSTACK_SECRET_KEY', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(26, 'paypal_currency', 'USD', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(27, 'paypal_conversion_rate', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(28, 'paypal_status', '0', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(29, 'PAYPAL_MODE', 'sandbox', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(30, 'PAYPAL_CLIENT_ID', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(31, 'PAYPAL_SECRET', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(32, 'stripe_currency', 'USD', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(33, 'stripe_conversion_rate', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(34, 'stripe_status', '0', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(35, 'STRIPE_MODE', 'sandbox', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(36, 'STRIPE_SECRET_KEY', '', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(37, 'STRIPE_PUBLIC_KEY', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(38, 'razorpay_currency', 'INR', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(39, 'razorpay_conversion_rate', '1', '2022-12-04 17:05:33', '2025-01-15 03:32:55'),
(40, 'razorpay_status', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(41, 'RAZORPAY_KEY', 'rzp_live_dhmv0SkYhJVNNt', '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(42, 'RAZORPAY_SECRET', 'QprOUy8yBJooMvt89Dhtnd20', '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(43, 'mollie_currency', 'EUR', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(44, 'mollie_conversion_rate', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(45, 'mollie_status', '0', '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(46, 'MOLLIE_KEY', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(47, 'im_currency', 'INR', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(48, 'im_conversion_rate', '79.84', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(49, 'im_status', '0', '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(50, 'IM_API_KEY', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(51, 'IM_AUTH_TOKEN', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(52, 'IM_URL', 'https://test.instamojo.com/api/1.1/payment-requests/', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(53, 'sslcommerz_currency', 'BDT', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(54, 'sslcommerz_conversion_rate', '92', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(55, 'sslcommerz_status', '0', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(56, 'sslcommerz_mode', 'sandbox', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(57, 'SSLCZ_STORE_ID', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(58, 'SSLCZ_STORE_PASSWD', NULL, '2022-12-04 17:05:33', '2025-01-15 03:30:10'),
(59, 'MAIL_DRIVER', 'smtp', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(60, 'MAIL_HOST', 'smtp.gmail.com', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(61, 'MAIL_PORT', '465', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(62, 'MAIL_USERNAME', 'indiaivfdigital@gmail.com', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(63, 'MAIL_PASSWORD', 'Sand#2025', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(64, 'MAIL_ENCRYPTION', 'tls', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(65, 'MAIL_FROM_ADDRESS', 'digital@indiaivf.in', '2022-12-04 17:05:33', '2025-01-22 05:39:10'),
(66, 'MAIL_FROM_NAME', '${APP_NAME}', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(67, 'MAIL_MAILER', 'smtp', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(68, 'update', 'Save', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(69, 'sign_up_left_text', 'Discover world best online courses here. 24k online course is waiting for you', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(70, 'sign_up_left_image', 'uploads_demo/home/hero-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(71, 'forgot_title', 'Forgot Password?', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(72, 'forgot_subtitle', 'Enter the email address you used when you joined and we’ll send you instructions to reset your password.            For security reasons, we do NOT store your password. So rest assured that we will never send your password via email.', '2022-12-04 17:05:33', '2025-01-13 03:07:22'),
(73, 'forgot_btn_name', 'Send Reset Instructions', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(74, 'facebook_url', '#', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(75, 'twitter_url', '#', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(76, 'linkedin_url', '#', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(77, 'pinterest_url', '#', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(78, 'app_instructor_footer_title', 'Join One Of The World’s Largest Learning Marketplaces.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(79, 'app_instructor_footer_subtitle', 'Donald valley teems with vapour around me, and the meridian sun strikes the upper surface of the impenetrable foliage of my tree', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(80, 'get_in_touch_title', 'Get in Touch', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(81, 'send_us_msg_title', 'Send Us a Message', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(82, 'contact_us_location', '32 Yaool, myself down around dupal the street, London', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(83, 'contact_us_email_one', 'mail@lmszai.co.uk', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(84, 'contact_us_email_two', 'info@lmazaiinner.co.uk', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(85, 'contact_us_phone_one', '328-456-07875', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(86, 'contact_us_phone_two', '128-456-07875', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(87, 'contact_us_map_link', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1839.0179632416985!2d89.5538504127622!3d22.801132631062536!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x39ff8f2b1098bf95%3A0xbce09c90b98f8380!2sJust%20Orders%20Khulna!5e0!3m2!1sen!2sbd!4v1636005141952!5m2!1sen!2sbd', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(88, 'contact_us_description', 'Strikes the upper surface of the impenetrable foliage of my trees, and but a few stray gleams steal about the human. It might take 6 -12 hour to replay', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(89, 'faq_title', 'Frequently Ask Questions.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(90, 'faq_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(91, 'faq_image_title', 'Still no luck?', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(92, 'faq_image', 'uploads_demo/setting\\faq-img.jpg', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(93, 'faq_tab_first_title', 'Item Support', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(94, 'faq_tab_first_subtitle', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a greater artist than now. When, while the lovely valley with vapour around me, and the meridian', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(95, 'faq_tab_sec_title', 'Licensing', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(96, 'faq_tab_sec_subtitle', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a greater artist than now. When, while the lovely valley with vapour around me, and the meridian', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(97, 'faq_tab_third_title', 'Your Account', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(98, 'faq_tab_third_subtitle', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a greater artist than now. When, while the lovely valley with vapour around me, and the meridian', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(99, 'faq_tab_four_title', 'Tax & Complications', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(100, 'faq_tab_four_subtitle', 'Ranquil existence, that I neglect my talents. I should be incapable of drawing a single stroke at the present moment; and yet I feel that was a greater artist than now. When, while the lovely valley with vapour around me, and the meridian', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(101, 'home_special_feature_first_logo', 'uploads_demo/setting\\feature-icon1.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(102, 'home_special_feature_first_title', 'Learn From Experts', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(103, 'home_special_feature_first_subtitle', 'Mornings of spring which I enjoy with my whole heart about the gen', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(104, 'home_special_feature_second_logo', 'uploads_demo/setting/feature-icon2.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(105, 'home_special_feature_second_title', 'Earn a Certificate', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(106, 'home_special_feature_second_subtitle', 'Mornings of spring which I enjoy with my whole heart about the gen', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(107, 'home_special_feature_third_logo', 'uploads_demo/setting\\feature-icon3.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(108, 'home_special_feature_third_title', '5000+ Courses', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(109, 'home_special_feature_third_subtitle', 'Serenity has taken possession of my entire soul, like these sweet spring', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(110, 'course_logo', 'uploads_demo/setting/courses-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(111, 'course_title', 'A Broad Selection Of Courses', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(112, 'course_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(113, 'bundle_course_logo', 'uploads_demo/setting/bundle-courses-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(114, 'bundle_course_title', 'Latest Bundle Courses', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(115, 'bundle_course_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(116, 'top_category_logo', 'uploads_demo/setting/categories-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(117, 'top_category_title', 'Our Top Categories', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(118, 'top_category_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(119, 'top_instructor_logo', 'uploads_demo/setting\\top-instructor-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(120, 'top_instructor_title', 'Top Rated Courses From Our Top Instructor.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(121, 'top_instructor_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(122, 'become_instructor_video', 'uploads_demo/setting/test.mp4', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(123, 'become_instructor_video_preview_image', 'uploads_demo/setting/video-poster.jpg', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(124, 'become_instructor_video_logo', 'uploads_demo/setting/top-instructor-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(125, 'become_instructor_video_title', 'We Only Accept Professional Courses Form Professional Instructors', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(126, 'become_instructor_video_subtitle', 'Noticed by me: when I hear the buzz of the little world among the stalks, and grow familiar with the countless indescribable forms of the insects and flies, then I feel the presence', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(127, 'customer_say_logo', 'uploads_demo/setting/customers-say-heading-img.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(128, 'customer_say_title', 'What Our Valuable Customers Say.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(129, 'customer_say_first_name', 'DANIEL JHON', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(130, 'customer_say_first_position', 'UI/UX DESIGNER', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(131, 'customer_say_first_comment_title', 'Great instructor, great course', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(132, 'customer_say_first_comment_description', 'Wonderful serenity has taken possession of my entire soul, like these sweet mornings of spring which I enjoy with my whole heart. I am alone, and feel the charm of existence in this spot', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(133, 'customer_say_first_comment_rating_star', '5', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(134, 'customer_say_second_name', 'NORTH', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(135, 'customer_say_second_position', 'DEVELOPER', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(136, 'customer_say_second_comment_title', 'Awesome course & good response', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(137, 'customer_say_second_comment_description', 'Noticed by me: when I hear the buzz of the little world among the stalks, and grow familiar with the countless indescribable forms of the insects and flies, then I feel the presence', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(138, 'customer_say_second_comment_rating_star', '4.5', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(139, 'customer_say_third_name', 'HIBRUPATH', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(140, 'customer_say_third_position', 'MARKETER', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(141, 'customer_say_third_comment_title', 'Fantastic course', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(142, 'customer_say_third_comment_description', 'Noticed by me: when I hear the buzz of the little world among the stalks, and grow familiar with the countless indescribable forms of the insects and flies, then I feel the presence', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(143, 'customer_say_third_comment_rating_star', '5', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(144, 'achievement_first_logo', 'uploads_demo/setting\\1.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(145, 'achievement_first_title', 'Successfully trained', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(146, 'achievement_first_subtitle', '2000+ students', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(147, 'achievement_second_logo', 'uploads_demo/setting\\2.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(148, 'achievement_second_title', 'Video courses', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(149, 'achievement_second_subtitle', '2000+ students', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(150, 'achievement_third_logo', 'uploads_demo/setting\\3.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(151, 'achievement_third_title', 'Expert instructor', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(152, 'achievement_third_subtitle', '2000+ students', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(153, 'achievement_four_logo', 'uploads_demo/setting\\4.png', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(154, 'achievement_four_title', 'Proudly Received', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(155, 'achievement_four_title', 'Proudly Received', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(156, 'achievement_four_subtitle', '2000+ students', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(157, 'support_faq_title', 'Frequently Ask Questions. 2', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(158, 'support_faq_subtitle', 'CHOOSE FROM 5,000 ONLINE VIDEO COURSES WITH NEW ADDITIONS 3', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(159, 'ticket_title', 'Is That Helpful?', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(160, 'ticket_subtitle', 'Are You Still Confusion?', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(161, 'cookie_button_name', 'Allow cookies', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(162, 'cookie_msg', 'Your experience on this site will be improved by allowing cookies', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(163, 'COOKIE_CONSENT_STATUS', '1', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(164, 'platform_charge', '2', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(165, 'sell_commission', '0', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(166, 'app_version', '25', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(167, 'current_version', '6.5', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(288, 'currency_id', '3', '2025-01-13 03:07:22', '2025-01-15 03:20:05'),
(289, 'FORCE_HTTPS', 'false', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(290, 'language_id', '1', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(291, 'TIMEZONE', 'UTC', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(292, 'pwa_enable', '0', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(293, 'enable_email_notification', '0', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(294, 'instagram_url', NULL, '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(295, 'tiktok_url', NULL, '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(296, 'app_black_logo', 'uploads/setting/1736757442-2SEchOB3nu.png', '2025-01-13 03:07:22', '2025-01-13 03:07:22'),
(297, 'mercado_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(298, 'mercado_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(299, 'mercado_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(300, 'MERCADO_PAGO_CLIENT_ID', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(301, 'MERCADO_PAGO_CLIENT_SECRET', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(302, 'flutterwave_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(303, 'flutterwave_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(304, 'flutterwave_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(305, 'FLW_PUBLIC_KEY', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(306, 'FLW_SECRET_KEY', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(307, 'FLW_SECRET_HASH', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(308, 'coinbase_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(309, 'coinbase_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(310, 'coinbase_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(311, 'coinbase_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(312, 'coinbase_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(313, 'zitopay_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(314, 'zitopay_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(315, 'zitopay_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(316, 'zitopay_username', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(317, 'iyzipay_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(318, 'iyzipay_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(319, 'iyzipay_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(320, 'iyzipay_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(321, 'iyzipay_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(322, 'iyzipay_secret', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(323, 'bitpay_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(324, 'bitpay_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(325, 'bitpay_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(326, 'bitpay_mode', 'testnet', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(327, 'bitpay_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(328, 'braintree_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(329, 'braintree_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(330, 'braintree_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(331, 'braintree_test_mode', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(332, 'braintree_merchant_id', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(333, 'braintree_public_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(334, 'braintree_private_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(335, 'binance_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(336, 'binance_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(337, 'binance_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(338, 'binance_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(339, 'binance_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(340, 'binance_secret', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(341, 'alipay_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(342, 'alipay_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(343, 'alipay_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(344, 'alipay_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(345, 'alipay_url', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(346, 'alipay_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(347, 'alipay_secret', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(348, 'xendit_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(349, 'xendit_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(350, 'xendit_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(351, 'xendit_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(352, 'xendit_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(353, 'paytm_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(354, 'paytm_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(355, 'paytm_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(356, 'paytm_mode', 'sandbox', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(357, 'paytm_url', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(358, 'paytm_key', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(359, 'paytm_secret', NULL, '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(360, 'maxicash_currency', 'AFA', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(361, 'maxicash_conversion_rate', '1', '2025-01-15 03:30:10', '2025-01-15 03:30:10'),
(362, 'maxicash_status', '0', '2025-01-15 03:30:10', '2025-01-15 03:30:11'),
(363, 'maxicash_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(364, 'maxicash_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(365, 'maxicash_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(366, 'payhere_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(367, 'payhere_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(368, 'payhere_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(369, 'payhere_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(370, 'payhere_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(371, 'payhere_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(372, 'cinetpay_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(373, 'cinetpay_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(374, 'cinetpay_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(375, 'cinetpay_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(376, 'cinetpay_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(377, 'cinetpay_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(378, 'voguepay_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(379, 'voguepay_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(380, 'voguepay_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(381, 'voguepay_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(382, 'voguepay_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(383, 'toyyibpay_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(384, 'toyyibpay_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(385, 'toyyibpay_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(386, 'toyyibpay_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(387, 'toyyibpay_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(388, 'toyyibpay_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(389, 'paymob_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(390, 'paymob_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(391, 'paymob_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(392, 'paymob_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(393, 'paymob_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(394, 'paymob_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(395, 'authorize_currency', 'AFA', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(396, 'authorize_conversion_rate', '1', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(397, 'authorize_status', '0', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(398, 'authorize_mode', 'sandbox', '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(399, 'authorize_key', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(400, 'authorize_secret', NULL, '2025-01-15 03:30:11', '2025-01-15 03:30:11'),
(401, 'gmeet_status', '1', '2025-01-21 07:06:50', '2025-01-21 07:06:50'),
(402, 'gmeet_client_id', '968963502497-cmmf1fojppsh1cdg60oigbh7qgm4h29s.apps.googleusercontent.com', '2025-01-21 07:06:50', '2025-02-18 03:28:24'),
(403, 'gmeet_client_secret', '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', '2025-01-21 07:06:50', '2025-02-18 03:28:24');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
CREATE TABLE IF NOT EXISTS `skills` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 0=deactivated',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `title`, `description`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Management', 'Management', 1, NULL, NULL, NULL),
(2, 'Web Development', 'Web Development', 1, NULL, NULL, NULL),
(3, 'Mobile Development', 'Mobile Development', 1, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `special_promotion_tags`
--

DROP TABLE IF EXISTS `special_promotion_tags`;
CREATE TABLE IF NOT EXISTS `special_promotion_tags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `special_promotion_tags_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `special_promotion_tag_courses`
--

DROP TABLE IF EXISTS `special_promotion_tag_courses`;
CREATE TABLE IF NOT EXISTS `special_promotion_tag_courses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `special_promotion_tag_id` bigint UNSIGNED NOT NULL,
  `course_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
CREATE TABLE IF NOT EXISTS `states` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `country_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `country_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dhaka', NULL, NULL),
(2, 1, 'Khulna', NULL, NULL),
(3, 1, 'Comilla', NULL, NULL),
(4, 2, 'California', NULL, NULL),
(5, 2, 'Texas', NULL, NULL),
(6, 2, 'Florida', NULL, NULL),
(7, 3, 'Argyll', NULL, NULL),
(8, 3, 'Belfast', NULL, NULL),
(9, 3, 'Cambridge', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  `country_id` bigint DEFAULT NULL,
  `province_id` bigint DEFAULT NULL,
  `state_id` bigint DEFAULT NULL,
  `city_id` bigint DEFAULT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `about_me` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `gender` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=approved, 0=pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `students_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `uuid`, `user_id`, `organization_id`, `country_id`, `province_id`, `state_id`, `city_id`, `first_name`, `last_name`, `phone_number`, `postal_code`, `address`, `about_me`, `gender`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(69, 'f6a7dfcc-1c41-47e1-a4a4-85456ae54956', 70, NULL, 2, NULL, NULL, NULL, 'Arpit', 'Agrawal', '9412552625', '204101', 'Mursan Gate Road', 'df', 'Male', 1, '2025-01-13 03:16:02', '2025-01-13 03:16:02', NULL),
(70, '78e01605-cda5-4cba-bd8f-75362567ec9a', 71, NULL, NULL, NULL, NULL, NULL, 'Sandeep', 'Kumar', '8178206697', NULL, NULL, NULL, NULL, 1, '2025-01-15 00:07:42', '2025-01-15 00:07:42', NULL),
(71, '0b151148-a34d-4736-a154-2ad585b67e0b', 72, NULL, 1, NULL, 3, 6, 'Priya', 'Sharma', '899999999', '11111111', 'Noida 18', NULL, NULL, 1, '2025-01-15 03:17:30', '2025-01-15 03:18:52', NULL),
(72, 'f5cd51ec-2931-4d9a-9670-05d5c377e8fc', 73, NULL, NULL, NULL, NULL, NULL, 'Rajneesh', 'Kumar', NULL, NULL, NULL, NULL, NULL, 1, '2025-01-21 06:11:20', '2025-01-21 06:11:20', NULL),
(73, 'be6c18e2-0ede-40fa-b98d-5181c5fe336a', 74, NULL, NULL, NULL, NULL, NULL, 'Digital', 'IIC', NULL, NULL, NULL, NULL, NULL, 1, '2025-03-29 07:10:40', '2025-03-29 07:10:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student_certificates`
--

DROP TABLE IF EXISTS `student_certificates`;
CREATE TABLE IF NOT EXISTS `student_certificates` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `certificate_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_id` bigint NOT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_certificates_uuid_unique` (`uuid`),
  UNIQUE KEY `student_certificates_certificate_number_unique` (`certificate_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
CREATE TABLE IF NOT EXISTS `subcategories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subcategories_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `uuid`, `category_id`, `name`, `slug`, `meta_title`, `meta_description`, `meta_keywords`, `og_image`, `created_at`, `updated_at`) VALUES
(1, '9f2e9f01-4b48-40a3-9d11-d1badce66abe', 1, 'Web Development', 'web-development', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'ee7dbc19-7ad1-4567-9c4f-12b1d5447e2d', 1, 'Data Science', 'data-science', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, '7cc4d2f8-529f-4e89-b28a-ed3a9a243883', 1, 'Mobile Development', 'mobile-development', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, '50017599-5bf8-401e-b8e8-ac74a5483ec4', 1, 'Programming Language', 'programming-language', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, '2d9561f5-abb6-49a9-8f01-b9871e0e377f', 1, 'Game Development', 'game-development', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'e5bd8dee-2b3d-4b4c-bc1f-5717b4049a00', 2, 'IT Certifications', 'it-certifications', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'aee6a731-0f3d-4abf-87d4-59636ce657f2', 2, 'Network & Security', 'network-security', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, '04ec60ec-ee72-4bbf-a58e-bce7fe2e8cbb', 2, 'Hardware', 'hardware', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(9, 'b74c0ee8-81ac-4c87-bace-dbbfd17b1be3', 2, 'Operating System & Servers', 'operating-system-servers', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(10, 'ef6c46a4-e09c-4af6-96e2-1995eeeee9ae', 3, 'Microsoft', 'microsoft', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(11, 'c966ea96-e96f-44a6-9b5a-ef9ae56844d4', 3, 'Apple', 'apple', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(12, 'f02d2d08-4acb-4cb8-8ce7-8d1bdaa6ca7c', 3, 'Google', 'google', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(13, '3b377226-0b6e-4896-a679-e12e329d6ffd', 4, 'Career Development', 'career-development', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(14, '57c46b26-520f-4286-bfc5-6372a9cd924a', 4, 'Creativity', 'creativity', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(15, 'bad12e18-78bb-46c1-8e2b-e428bda8eb5d', 5, 'Communication', 'communication', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(16, 'e593cfab-7cdd-40d9-a0f2-27f18bf02b89', 5, 'Management', 'management', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(17, '37f7ed7e-d3da-470b-9be6-7655342457af', 5, 'Sales', 'sales', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(18, '9377e664-e92f-4839-ba85-829629ad296d', 7, 'Web Design', 'web-design', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(19, '0e3195ef-68c2-4044-8ee3-727cd504e586', 7, 'Graphic Design', 'graphic-design', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(20, '41c9906d-1a92-4529-93f3-75ee342dbdb3', 7, 'Game Design', 'game-design', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(21, '051ab930-2a76-4e6c-a1a6-2d6681427e4b', 7, 'Fashion Design', 'fashion-design', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(22, '5cafa706-4015-49e6-babf-0a7f0495012f', 7, 'User Experience Design', 'user-experience-design', NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(23, '18653153-1f51-461e-9281-37a560a54b85', 1, 'dfhdgfsdg', 'dfhdgfsdg', 'fdsf', NULL, NULL, NULL, '2025-01-13 03:19:22', '2025-01-13 03:19:22'),
(24, '04bd8d10-2cad-46ad-a782-d4962e133a46', 8, 'IVF Fellowship', 'IVF-Fellowship', 'IVF Fellowship', 'IVF Fellowship', 'IVF Fellowship', NULL, '2025-01-15 02:41:18', '2025-01-15 02:41:18');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_commission_histories`
--

DROP TABLE IF EXISTS `subscription_commission_histories`;
CREATE TABLE IF NOT EXISTS `subscription_commission_histories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `monthly_distribution_history_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sub_amount` decimal(12,2) NOT NULL,
  `commission_percentage` decimal(2,2) NOT NULL,
  `admin_commission` decimal(12,2) NOT NULL,
  `total_amount` decimal(8,2) NOT NULL,
  `paid_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_questions`
--

DROP TABLE IF EXISTS `support_ticket_questions`;
CREATE TABLE IF NOT EXISTS `support_ticket_questions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `question` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `support_ticket_questions`
--

INSERT INTO `support_ticket_questions` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'Where can I see the status of my refund?', ' In the Refund Status column you can see the date your refund request was submitted or when it was processed.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'When will I receive my refund?', ' Refund requests are submitted immediately to your payment processor or financial institution after Udemy has received and processed your request. It may take  5 to 10 business days or longer to post the funds in your account, depending on your financial institution or location.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'Why was my refund request denied?', ' All eligible courses purchased on Udemy can be refunded within 30 days, provided the request meets the guidelines in our refund policy. ', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'What is a “credit refund”?', ' In cases where a transaction is not eligible for a refund to your original payment method, the refund will be granted using LMSZAI Credit', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, 'Where can I see the status of my refund?', ' In the Refund Status column you can see the date your refund request was submitted or when it was processed.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, 'When will I receive my refund?', ' Refund requests are submitted immediately to your payment processor or financial institution after Udemy has received and processed your request. It may take  5 to 10 business days or longer to post the funds in your account, depending on your financial institution or location.', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, 'Why was my refund request denied?', ' All eligible courses purchased on Udemy can be refunded within 30 days, provided the request meets the guidelines in our refund policy. ', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, 'What is a “credit refund”?', ' In cases where a transaction is not eligible for a refund to your original payment method, the refund will be granted using LMSZAI Credit', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
CREATE TABLE IF NOT EXISTS `tags` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tags_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `uuid`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'd45fd1e7-a1e0-4d3f-954d-bd56dc95e48f', 'Design', 'design', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, '90bfec22-452f-42f4-b9aa-03c053aecc24', 'Development', 'development', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'b375ca10-66e9-43c1-8593-a6bdcc8ab3d9', 'IT', 'it', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'eecd9f5d-f023-4fe2-afcb-23b9ccc558b9', 'Programming', 'programming', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(5, '8f9fbd32-7878-443a-a531-faf1c4428b31', 'Travel', 'travel', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(6, '235b8c44-a340-4929-a48c-6238314d6af4', 'Music', 'music', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(7, '36ec1ef2-5bca-4d06-9446-a5d8ab6abdab', 'Digital marketing', 'digital-marketing', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(8, 'd8dc6caa-b578-49f6-aaca-e25783afe34b', 'Science', 'science', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(9, '346c01be-ab53-406f-acc4-73c5fddc0b6f', 'Math', 'math', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `tag_products`
--

DROP TABLE IF EXISTS `tag_products`;
CREATE TABLE IF NOT EXISTS `tag_products` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `product_tag_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `take_exams`
--

DROP TABLE IF EXISTS `take_exams`;
CREATE TABLE IF NOT EXISTS `take_exams` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `exam_id` bigint NOT NULL,
  `number_of_correct_answer` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `take_exams`
--

INSERT INTO `take_exams` (`id`, `user_id`, `exam_id`, `number_of_correct_answer`, `created_at`, `updated_at`) VALUES
(9, 72, 14, 3, '2025-01-21 05:48:49', '2025-01-21 05:50:42');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

DROP TABLE IF EXISTS `team_members`;
CREATE TABLE IF NOT EXISTS `team_members` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `designation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `image`, `name`, `designation`, `created_at`, `updated_at`) VALUES
(1, 'uploads_demo/team_member/1.jpg', 'Arnold keens', 'CREATIVE DIRECTOR', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(2, 'uploads_demo/team_member/2.jpg', 'James Bond', 'Designer', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(3, 'uploads_demo/team_member/3.jpg', 'Ketty Perry', 'Customer Support', '2022-12-04 17:05:33', '2022-12-04 17:05:33'),
(4, 'uploads_demo/team_member/4.jpg', 'Scarlett Johansson', 'CREATIVE DIRECTOR', '2022-12-04 17:05:33', '2022-12-04 17:05:33');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
CREATE TABLE IF NOT EXISTS `tickets` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ticket_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint DEFAULT '1' COMMENT '1=Open, 2=Closed',
  `user_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED DEFAULT NULL,
  `related_service_id` bigint UNSIGNED DEFAULT NULL,
  `priority_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tickets_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_departments`
--

DROP TABLE IF EXISTS `ticket_departments`;
CREATE TABLE IF NOT EXISTS `ticket_departments` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_departments_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_messages`
--

DROP TABLE IF EXISTS `ticket_messages`;
CREATE TABLE IF NOT EXISTS `ticket_messages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint UNSIGNED DEFAULT NULL,
  `sender_user_id` bigint UNSIGNED DEFAULT NULL,
  `reply_admin_user_id` bigint UNSIGNED DEFAULT NULL,
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_priorities`
--

DROP TABLE IF EXISTS `ticket_priorities`;
CREATE TABLE IF NOT EXISTS `ticket_priorities` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_priorities_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_related_services`
--

DROP TABLE IF EXISTS `ticket_related_services`;
CREATE TABLE IF NOT EXISTS `ticket_related_services` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_related_services_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `hash` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `type` tinyint DEFAULT NULL,
  `order_item_id` bigint UNSIGNED DEFAULT NULL,
  `amount` decimal(12,3) NOT NULL DEFAULT '0.000',
  `narration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transactions_hash_unique` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `area_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` tinyint NOT NULL DEFAULT '2' COMMENT '1=admin, 2=instructor, 3=student',
  `phone_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `lat` decimal(12,8) DEFAULT NULL,
  `long` decimal(12,8) DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `forgot_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `og_image` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_affiliator` tinyint NOT NULL DEFAULT '0',
  `balance` int NOT NULL DEFAULT '0',
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_mobile_number_unique` (`mobile_number`)
) ENGINE=InnoDB AUTO_INCREMENT=75 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `area_code`, `mobile_number`, `email_verified_at`, `password`, `role`, `phone_number`, `address`, `lat`, `long`, `image`, `avatar`, `forgot_token`, `provider_id`, `meta_title`, `meta_description`, `meta_keywords`, `og_image`, `remember_token`, `created_at`, `updated_at`, `is_affiliator`, `balance`, `deleted_at`) VALUES
(1, 'Administration', 'admin@gmail.com', NULL, NULL, '2022-12-04 17:05:33', '$2y$10$39kGbtpWo/K3QLykJnUx8e5eVLU.p1ULgQNx0d8TcTrkFo5a3wIZe', 1, '+8801999999999', 'Dhaka, Bangladesh', NULL, NULL, 'uploads_demo/user/admin-avatar.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-04 17:05:33', '2025-01-13 03:07:56', 0, 0, NULL),
(70, 'Arpit Agrawal', 'User1@gmail.com', '1', '9412552625', '2025-01-13 03:16:02', '$2y$10$EGDY10.uKiQTz/Z3dJ3CkOH9NN42jpeBLKwbrG8PlzMKPXiZ/PRhC', 2, '9412552625', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-01-13 03:16:02', '2025-01-13 03:16:02', 0, 0, NULL),
(71, 'Sandeep Kumar', 'indiaivfdigital@gmail.com', '44', '8178206697', '2025-01-15 00:07:42', '$2y$10$16bYJrm.VlkfdTy3kSlf7eCbU0Ni0PYtzHT1cjN3SCRZ9p5mYnd7G', 2, '8178206697', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ImWo5a7LuNzybq77pbw43MLiutplxMlzz6odZLtgNbikQHpgTq98rdcoubiJ', '2025-01-15 00:07:42', '2025-01-15 02:39:25', 0, 0, NULL),
(72, 'Priya Sharma', 'iampriyasharma13@gmail.com', '44', '899999999', '2025-01-15 03:17:30', '$2y$10$zjvHt9OYvSkb0DfSarjh0uY.DuODa5BjUmMhDrB77g54QLevKBdH.', 3, '899999999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'h11qyUhsBc7Z2tZ2zCzCT5L43bKUs1uOjWVE7CSSjn47FHDVkvmnTiGF8fW4', '2025-01-15 03:17:30', '2025-01-15 03:17:30', 0, 0, NULL),
(73, 'Rajneesh Kumar', 'rajneeshkumar088@gmail.com', NULL, NULL, '2025-01-21 06:11:20', NULL, 3, NULL, NULL, NULL, NULL, NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLltkNaxI_Xr7abUg2UiAV64uy5umC896iQOj6-dgMtUC2xVIk=s96-c', NULL, '109402478301066044110', NULL, NULL, NULL, NULL, NULL, '2025-01-21 06:11:20', '2025-01-21 06:11:20', 0, 0, NULL),
(74, 'Digital IIC', 'adsdigitaliic@gmail.com', NULL, NULL, '2025-03-29 07:10:40', NULL, 3, NULL, NULL, NULL, NULL, NULL, 'https://lh3.googleusercontent.com/a/ACg8ocK7uWZ4S4HxTmV5jIWu0_p9ZBfehnOltUtGUyD6H_XEZnerhA=s96-c', NULL, '104091506237715462726', NULL, NULL, NULL, NULL, NULL, '2025-03-29 07:10:40', '2025-03-29 07:10:40', 0, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_badges`
--

DROP TABLE IF EXISTS `user_badges`;
CREATE TABLE IF NOT EXISTS `user_badges` (
  `user_id` bigint UNSIGNED NOT NULL,
  `ranking_level_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_badges`
--

INSERT INTO `user_badges` (`user_id`, `ranking_level_id`) VALUES
(71, 1),
(71, 2),
(71, 3),
(71, 4),
(71, 5);

-- --------------------------------------------------------

--
-- Table structure for table `user_cards`
--

DROP TABLE IF EXISTS `user_cards`;
CREATE TABLE IF NOT EXISTS `user_cards` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `card_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_holder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `month` int NOT NULL,
  `year` year NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_cards_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_follower`
--

DROP TABLE IF EXISTS `user_follower`;
CREATE TABLE IF NOT EXISTS `user_follower` (
  `user_id` bigint UNSIGNED NOT NULL,
  `follower_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_packages`
--

DROP TABLE IF EXISTS `user_packages`;
CREATE TABLE IF NOT EXISTS `user_packages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `package_id` bigint UNSIGNED NOT NULL,
  `payment_id` bigint UNSIGNED DEFAULT NULL,
  `subscription_type` tinyint NOT NULL DEFAULT '1',
  `enroll_date` datetime NOT NULL,
  `expired_date` datetime NOT NULL,
  `student` int NOT NULL DEFAULT '0',
  `instructor` int NOT NULL DEFAULT '0',
  `course` int NOT NULL DEFAULT '0',
  `consultancy` int NOT NULL DEFAULT '0',
  `subscription_course` int NOT NULL DEFAULT '0',
  `bundle_course` int NOT NULL DEFAULT '0',
  `product` int NOT NULL DEFAULT '0',
  `device` int NOT NULL DEFAULT '0',
  `admin_commission` int NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '1',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_paypals`
--

DROP TABLE IF EXISTS `user_paypals`;
CREATE TABLE IF NOT EXISTS `user_paypals` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet_recharges`
--

DROP TABLE IF EXISTS `wallet_recharges`;
CREATE TABLE IF NOT EXISTS `wallet_recharges` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `payment_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wallet_recharges_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

DROP TABLE IF EXISTS `wishlists`;
CREATE TABLE IF NOT EXISTS `wishlists` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `course_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `bundle_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdraws`
--

DROP TABLE IF EXISTS `withdraws`;
CREATE TABLE IF NOT EXISTS `withdraws` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL,
  `beneficiary_id` bigint UNSIGNED DEFAULT NULL,
  `transection_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(8,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=pending, 1=complete, 2=rejected',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `withdraws_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zoom_settings`
--

DROP TABLE IF EXISTS `zoom_settings`;
CREATE TABLE IF NOT EXISTS `zoom_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `account_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `api_key` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_secret` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `host_video` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT 'true, false',
  `participant_video` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT 'true, false',
  `waiting_room` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT 'true, false',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=disable, 1=active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scorm_sco`
--
ALTER TABLE `scorm_sco`
  ADD CONSTRAINT `scorm_sco_scorm_id_foreign` FOREIGN KEY (`scorm_id`) REFERENCES `scorm` (`id`);

--
-- Constraints for table `scorm_sco_tracking`
--
ALTER TABLE `scorm_sco_tracking`
  ADD CONSTRAINT `scorm_sco_tracking_sco_id_foreign` FOREIGN KEY (`sco_id`) REFERENCES `scorm_sco` (`id`),
  ADD CONSTRAINT `scorm_sco_tracking_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
