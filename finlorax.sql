-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: finlorax_db
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `about`
--

DROP TABLE IF EXISTS `about`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about` (
  `id` int NOT NULL AUTO_INCREMENT,
  `headline` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subheadline` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `experience_years` int DEFAULT '5',
  `clients_count` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '200+',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about`
--

LOCK TABLES `about` WRITE;
/*!40000 ALTER TABLE `about` DISABLE KEYS */;
INSERT INTO `about` VALUES (1,'Your Trusted Tax & Compliance Partner','Expert guidance for individuals and businesses','FinloraX Associates is a full-service tax consultancy based in Chennai. We specialise in Income Tax, GST, accounting outsourcing, and business registrations. Our certified experts deliver timely, accurate, and cost-effective financial solutions so you can focus on growing your business.',5,'200+','2026-04-21 12:50:14');
/*!40000 ALTER TABLE `about` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `about_bullets`
--

DROP TABLE IF EXISTS `about_bullets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about_bullets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `about_id` int NOT NULL,
  `bullet` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `about_id` (`about_id`),
  CONSTRAINT `about_bullets_ibfk_1` FOREIGN KEY (`about_id`) REFERENCES `about` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about_bullets`
--

LOCK TABLES `about_bullets` WRITE;
/*!40000 ALTER TABLE `about_bullets` DISABLE KEYS */;
INSERT INTO `about_bullets` VALUES (9,1,'Expert guidance on Income Tax, GST & Compliance',0),(10,1,'Transparent advice with timely filings',1),(11,1,'Smart tax-saving strategies tailored for you',2),(12,1,'End-to-end support for all business finances',3);
/*!40000 ALTER TABLE `about_bullets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'admin','$2a$12$wJEEI2hKizFeK/aOFebGluQynsxsV/KhrMlIDqNt6O7513dJTe3z2','2026-04-21 09:57:03');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_info`
--

DROP TABLE IF EXISTS `contact_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_info`
--

LOCK TABLES `contact_info` WRITE;
/*!40000 ALTER TABLE `contact_info` DISABLE KEYS */;
INSERT INTO `contact_info` VALUES (1,'?','No.6/18, The Marl, 2nd Floor, Anna Nagar (W), Chennai 600040',0,1),(2,'?','044-4511 2242',1,1),(3,'✉️','enquiry@finlorax.in',2,1),(4,'?','1st Main St, Y Block, Anna Nagar, Chennai, Tamil Nadu 600040',1,1),(5,'?','9597927469',2,1),(6,'✉️','finloraxassociates@gmail.com',3,1);
/*!40000 ALTER TABLE `contact_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_queries`
--

DROP TABLE IF EXISTS `contact_queries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_queries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `status` enum('unread','read','replied') COLLATE utf8mb4_unicode_ci DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_queries`
--

LOCK TABLES `contact_queries` WRITE;
/*!40000 ALTER TABLE `contact_queries` DISABLE KEYS */;
INSERT INTO `contact_queries` VALUES (1,'Girija','thilagamconstructions@gmail.com','867835846765','Registrations','dfggg hrth','replied','2026-04-21 10:43:02');
/*!40000 ALTER TABLE `contact_queries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exp_items`
--

DROP TABLE IF EXISTS `exp_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exp_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `num` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exp_items`
--

LOCK TABLES `exp_items` WRITE;
/*!40000 ALTER TABLE `exp_items` DISABLE KEYS */;
INSERT INTO `exp_items` VALUES (1,'01','?‍?','Customer-First Policy','We collaborate with customers to ensure they get answers to all questions — never assuming we know everything.',0,1),(2,'02','?','Updated Developments','Our professionals stay on top of the latest GST and tax changes so you are never at risk of non-compliance.',1,1),(3,'03','?','Continuous Improvement','We believe in continuous growth and take every piece of consumer feedback seriously to keep raising the bar.',2,1),(4,'01','?‍?','Customer-First Policy','We prioritize understanding our clients\' needs and provide clear, practical solutions—ensuring every query is addressed with attention and care.',1,1),(5,'02','?','Updated Developments','Our professionals stay aligned with the latest tax laws, GST updates, and regulatory changes to ensure complete compliance and zero risk.',2,1),(6,'03','?','Continuous Improvement','We continuously refine our processes based on client feedback and industry developments to deliver better, faster, and more reliable services.',3,1);
/*!40000 ALTER TABLE `exp_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_detail_items`
--

DROP TABLE IF EXISTS `service_detail_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_detail_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `section_id` int NOT NULL,
  `item` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `section_id` (`section_id`),
  CONSTRAINT `service_detail_items_ibfk_1` FOREIGN KEY (`section_id`) REFERENCES `service_detail_sections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=337 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_detail_items`
--

LOCK TABLES `service_detail_items` WRITE;
/*!40000 ALTER TABLE `service_detail_items` DISABLE KEYS */;
INSERT INTO `service_detail_items` VALUES (172,47,'Individuals',0),(173,47,'Hindu Undivided Families (HUF)',1),(174,47,'Firms and Limited Liability Partnerships (LLPs)',2),(175,47,'Companies',3),(176,47,'Association of Persons (AOP) / Body Of Individuals (BOI)',4),(177,47,'Local Authorities and Other Artificial Juridical Persons',5),(178,48,'Tax Planning & Advisory',0),(179,48,'Advance Tax Calculations',1),(264,79,'New GST registration for businesses',0),(265,79,'Amendments in GST details (address, business structure, etc.)',1),(266,80,'Monthly, quarterly, and annual return filing',0),(267,80,'Timely compliance with GST regulations',1),(268,80,'Reconciliation of GST returns',2),(269,81,'ITC eligibility analysis',0),(270,81,'Maximizing input credit benefits',1),(271,81,'ITC reconciliation and error correction',2),(272,82,'Handling GST notices and queries',0),(273,82,'Assessment support and documentation',1),(274,82,'Reply drafting and submission',2),(275,83,'Refund application processing',0),(276,83,'Export refunds and inverted duty refunds',1),(277,83,'Follow-up with departments for faster processing',2),(282,85,'Personal Loan Assistance',0),(283,85,'Business Loan Consultation',1),(284,85,'Home Loan Guidance',2),(285,85,'Working Capital Loan',3),(286,86,'Bookkeeping & day-to-day accounting',0),(287,86,'Financial reporting & MIS',1),(288,86,'GST Process',2),(289,86,'Bank reconciliation',3),(290,86,'Payroll support',4),(291,86,'Compliance & documentation',5),(322,95,'Private Limited Company Registration',0),(323,95,'One Person Company (OPC) Registration',1),(324,95,'Limited Liability Partnership (LLP) Registration',2),(325,95,'Partnership Firm Registration',3),(326,96,'MSME Registration',0),(327,96,'PAN Registration & Corrections',1),(328,96,'TAN Registration',2),(329,96,'Professional Tax Registration',3),(330,97,'FSSAI (Food & Catering License)',0),(331,97,'Import Export Code (IEC)',1),(332,97,'Shop & Establishment License',2),(333,97,'Factory License',3),(334,97,'Fire License',4),(335,97,'Trade Mark License',5),(336,98,'Digital Signature (DSC)',0);
/*!40000 ALTER TABLE `service_detail_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_detail_sections`
--

DROP TABLE IF EXISTS `service_detail_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_detail_sections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` int NOT NULL,
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subheading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `service_id` (`service_id`),
  CONSTRAINT `service_detail_sections_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_detail_sections`
--

LOCK TABLES `service_detail_sections` WRITE;
/*!40000 ALTER TABLE `service_detail_sections` DISABLE KEYS */;
INSERT INTO `service_detail_sections` VALUES (47,11,'Our Services Include:','Preparation and filing of Income Tax Returns for:',0),(48,11,'Additional Tax Services:',NULL,1),(79,12,'✔ GST Registration & Amendments',NULL,0),(80,12,'✔ GST Return Filing & Compliance',NULL,1),(81,12,'✔ Input Tax Credit (ITC) Advisory',NULL,2),(82,12,'✔ GST Assessments & Departmental Notices',NULL,3),(83,12,'✔ GST Refund Services',NULL,4),(85,15,'Our Loan Support Services Include:',NULL,0),(86,13,'Our Services Include:',NULL,0),(95,14,'Our Registration Services Include:',NULL,0),(96,14,'Business & Tax Registrations:',NULL,1),(97,14,'Licenses & Certifications:',NULL,2),(98,14,'Additional Services:',NULL,3);
/*!40000 ALTER TABLE `service_detail_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_item_detail_section_items`
--

DROP TABLE IF EXISTS `service_item_detail_section_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_item_detail_section_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `section_id` int NOT NULL,
  `item` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `section_id` (`section_id`),
  CONSTRAINT `service_item_detail_section_items_ibfk_1` FOREIGN KEY (`section_id`) REFERENCES `service_item_detail_sections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1403 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_item_detail_section_items`
--

LOCK TABLES `service_item_detail_section_items` WRITE;
/*!40000 ALTER TABLE `service_item_detail_section_items` DISABLE KEYS */;
INSERT INTO `service_item_detail_section_items` VALUES (305,69,'Salaried employees earning above the basic exemption limit',0),(306,69,'Freelancers and self-employed professionals',1),(307,69,'Investors with capital gains from stocks or property',2),(308,69,'Individuals with foreign income or assets',3),(309,69,'Those seeking tax refunds on excess TDS deducted',4),(310,70,'Collect and review all income documents (Form 16, bank statements, etc.)',0),(311,70,'Identify eligible deductions under 80C, 80D, HRA, LTA, and more',1),(312,70,'Prepare and e-file the correct ITR form on your behalf',2),(313,70,'Respond to any income tax notices or queries',3),(314,70,'Follow up on your refund status until credited',4),(315,71,'Separate basic exemption limit for the HUF entity',0),(316,71,'Additional 80C deductions of up to ₹1.5 Lakh',1),(317,71,'Effective income splitting to reduce overall tax burden',2),(318,71,'Separate PAN and bank account for the family unit',3),(319,72,'HUF deed drafting and PAN registration',0),(320,72,'Annual ITR filing for the HUF',1),(321,72,'Advisory on income allocation between HUF and members',2),(322,72,'Handling capital gains from HUF assets',3),(323,72,'Compliance with HUF-specific tax provisions',4),(324,73,'ITR-5 preparation and e-filing for firms and LLPs',0),(325,73,'Partner remuneration and interest on capital calculations',1),(326,73,'Tax audit support (if applicable under Section 44AB)',2),(327,73,'Capital gains on dissolution or reconstitution',3),(328,73,'Advance tax estimation and challan payments',4),(329,74,'Dedicated relationship manager for your firm',0),(330,74,'Proactive reminders for all deadlines',1),(331,74,'Secure document management and record keeping',2),(332,74,'Year-round advisory support for tax planning',3),(333,75,'ITR-6 preparation and e-filing',0),(334,75,'MAT (Minimum Alternate Tax) computation',1),(335,75,'Deferred tax computation and disclosure',2),(336,75,'TDS compliance and reconciliation',3),(337,75,'Transfer pricing documentation (if applicable)',4),(338,76,'Tax-efficient structuring of director remuneration',0),(339,76,'Tax planning for dividend distribution',1),(340,76,'Assistance with tax assessments and appeals',2),(341,76,'Representation before income tax authorities',3),(342,77,'Determination of residential status for AOP/BOI',0),(343,77,'Computation of income and applicable tax rates',1),(344,77,'Applicability of AMT (Alternative Minimum Tax)',2),(345,77,'Return filing and self-assessment tax payment',3),(346,77,'Compliance with section 167B provisions',4),(347,78,'Assessment of taxability and exemptions available',0),(348,78,'ITR-7 preparation for trusts and charitable bodies',1),(349,78,'Compliance with Section 10(20), 10(23) and related provisions',2),(350,78,'Handling assessments and departmental queries',3),(351,78,'Advisory on income application and accumulation rules',4),(352,79,'Investment planning under Section 80C, 80D, 80CCD',0),(353,79,'HRA, LTA, and salary structuring for employees',1),(354,79,'Capital gains planning — short-term vs long-term',2),(355,79,'Real estate transaction advisory',3),(356,79,'Business expense optimisation and deduction planning',4),(357,80,'Quarterly tax review meetings',0),(358,80,'Advance tax calculation and timely payment',1),(359,80,'Changes in law — impact analysis and restructuring',2),(360,80,'Representation if assessments are triggered',3),(361,81,'Estimation of annual taxable income',0),(362,81,'Computation of advance tax instalments (June, Sept, Dec, March)',1),(363,81,'Challan generation and payment assistance',2),(364,81,'Adjustment of TDS credits before calculation',3),(365,81,'Reconciliation at year-end to minimise final tax dues',4),(809,171,'Businesses with turnover above ₹40 lakh (₹20 lakh for services)',0),(810,171,'All e-commerce operators and sellers',1),(811,171,'Businesses making inter-state supplies',2),(812,171,'Importers and exporters',3),(813,171,'Casual taxable persons',4),(814,172,'PAN card of business / proprietor',0),(815,172,'Aadhar card and photograph',1),(816,172,'Proof of business address',2),(817,172,'Bank account statement or cancelled cheque',3),(818,172,'Partnership deed / MOA / AOA (if applicable)',4),(819,173,'Document collection and verification',0),(820,173,'Application preparation on GST portal',1),(821,173,'ARN generation and tracking',2),(822,173,'GSTIN certificate download and delivery',3),(823,173,'Post-registration compliance guidance',4),(824,174,'Change of business address (principal or additional place)',0),(825,174,'Addition or deletion of partners / directors',1),(826,174,'Change in business name or trade name',2),(827,174,'Addition of new business verticals',3),(828,174,'Cancellation of GST registration',4),(829,175,'GSTR-1 (Outward supplies) — monthly or quarterly',0),(830,175,'GSTR-3B (Summary return) — monthly or quarterly',1),(831,175,'GSTR-9 (Annual return)',2),(832,175,'GSTR-9C (Reconciliation statement if applicable)',3),(833,175,'GSTR-4 (Composition scheme annual return)',4),(834,175,'CMP-08 (Composition quarterly statement)',5),(835,176,'Purchase and sales data collection from you',0),(836,176,'Reconciliation with GSTR-2B for ITC verification',1),(837,176,'Preparation and review of return drafts',2),(838,176,'Filing on the GST portal before due date',3),(839,176,'Acknowledgement and summary shared with you',4),(840,177,'Monitoring and tracking of all applicable GST due dates',0),(841,177,'Proactive alerts before filing deadlines',1),(842,177,'Ensuring accurate outward and inward supply reporting',2),(843,177,'Compliance with e-invoicing and e-way bill requirements',3),(844,177,'Maintaining audit-ready GST records throughout the year',4),(845,178,'Zero late fees and interest charges',0),(846,178,'Uninterrupted Input Tax Credit claims',1),(847,178,'Reduced risk of GST notices and scrutiny',2),(848,178,'Better financial credibility with banks and partners',3),(849,178,'Seamless annual return filing at year-end',4),(850,179,'Custom compliance calendar tailored to your business',0),(851,179,'Dedicated GST manager assigned to your account',1),(852,179,'Real-time updates on GST law changes',2),(853,179,'Monthly compliance health-check report',3),(854,180,'GSTR-1 vs GSTR-3B reconciliation (outward supplies)',0),(855,180,'GSTR-2B vs purchase register reconciliation (ITC matching)',1),(856,180,'Books of accounts vs GST portal data reconciliation',2),(857,180,'Annual reconciliation for GSTR-9 and GSTR-9C preparation',3),(858,180,'TDS/TCS reconciliation under GST (GSTR-7 / GSTR-8)',4),(859,181,'Download of portal data (GSTR-1, GSTR-2B, GSTR-3B)',0),(860,181,'Comparison with your purchase and sales register',1),(861,181,'Identification of mismatches and missing invoices',2),(862,181,'Communication with vendors for correction',3),(863,181,'Filing amendments or adjustments in subsequent returns',4),(864,181,'Final reconciliation report shared with you',5),(865,182,'Prevents wrongful ITC claims that attract penalties',0),(866,182,'Ensures GSTR-9 annual return accuracy',1),(867,182,'Reduces exposure to department scrutiny',2),(868,182,'Helps recover genuine ITC that may have been missed',3),(869,183,'Review of all purchases and expenses for ITC admissibility',0),(870,183,'Identification of blocked credits under Section 17(5)',1),(871,183,'Assessment of ITC on capital goods and their reversal rules',2),(872,183,'Proportional ITC calculation for mixed-use supplies',3),(873,183,'Compliance with Section 16 conditions (payment, receipt, return filing)',4),(874,184,'Claiming ITC on personal-use or non-business expenses',0),(875,184,'Claiming ITC without matching supplier GSTR-1 filing',1),(876,184,'ITC on goods and services used for exempt supplies',2),(877,184,'ITC on motor vehicles and food expenses (blocked credits)',3),(878,184,'Missing ITC due to non-reconciliation with GSTR-2B',4),(879,185,'Vendor compliance monitoring — ensuring suppliers file GSTR-1 on time',0),(880,185,'Timely reconciliation with GSTR-2B to claim all available credits',1),(881,185,'Identification of overlooked ITC on capital goods and services',2),(882,185,'Structuring procurements to maximize eligible ITC',3),(883,185,'Advisory on transitional credits and special situations',4),(884,186,'Tracking non-compliant vendors whose ITC is at risk',0),(885,186,'Communication templates to chase vendor filings',1),(886,186,'Reporting on vendor GST compliance health',2),(887,186,'Recommendations on vendor replacement if persistently non-compliant',3),(888,187,'Excess ITC claimed beyond GSTR-2B availability',0),(889,187,'ITC claimed on invoices not uploaded by suppliers',1),(890,187,'Duplicate ITC claims on the same invoice',2),(891,187,'ITC claimed in wrong tax period',3),(892,187,'ITC reversal shortfalls on exempt or non-business supplies',4),(893,188,'Month-wise GSTR-2B vs purchase register comparison',0),(894,188,'Root cause identification for each mismatch',1),(895,188,'Supplier follow-up for missing GSTR-1 entries',2),(896,188,'Filing GSTR-3B amendments wherever applicable',3),(897,188,'Documentation maintained for audit trail',4),(898,189,'ASMT-10: Scrutiny of returns',0),(899,189,'DRC-01: Summary of demand for tax and interest',1),(900,189,'DRC-01A: Pre-show cause notice for voluntary payment',2),(901,189,'GSTR mismatch notices (ITC reversal demands)',3),(902,189,'Cancellation of registration show cause notices',4),(903,189,'Audit notices under Section 65 and 66',5),(904,190,'Thorough analysis of the notice and underlying data',0),(905,190,'Gathering supporting documents and evidence',1),(906,190,'Drafting a detailed, legally sound reply',2),(907,190,'Submission within the stipulated time',3),(908,190,'Follow-up until the notice is closed or resolved',4),(909,191,'Provisional assessment (Section 60)',0),(910,191,'Scrutiny of returns (Section 61)',1),(911,191,'Best judgment assessment (Section 62 & 63)',2),(912,191,'Summary assessment (Section 64)',3),(913,191,'GST audit by department (Section 65 & 66)',4),(914,192,'Reconciliation statements for all return periods',0),(915,192,'Explanation for differences in turnover or ITC',1),(916,192,'Supporting invoices and purchase records',2),(917,192,'Bank statements and payment proofs',3),(918,192,'Detailed written submissions and replies',4),(919,193,'Show cause notices (SCN) for tax demand',0),(920,193,'ASMT-10 scrutiny reply with supporting data',1),(921,193,'DRC-01A voluntary compliance response',2),(922,193,'ITC mismatch and reversal objections',3),(923,193,'Departmental audit query responses',4),(924,193,'E-way bill discrepancy explanations',5),(925,194,'In-depth review of notice and applicable provisions',0),(926,194,'Collection of all supporting evidence',1),(927,194,'Clear, structured reply with legal backing',2),(928,194,'Filing on the GST portal with acknowledgement',3),(929,194,'Personal hearing representation if required',4),(930,195,'Exports of goods or services (zero-rated supply)',0),(931,195,'Inverted duty structure (ITC accumulation)',1),(932,195,'Excess balance in electronic cash ledger',2),(933,195,'Tax paid on supplies later held exempt',3),(934,195,'Deemed exports and supply to SEZ units',4),(935,196,'Eligibility check and refund amount calculation ',0),(936,196,'Preparation of refund application (RFD-01)',1),(937,196,'Supporting documents compilation and upload',2),(938,196,'Tracking application status on the GST portal',3),(939,196,'Response to any deficiency memo (RFD-03) from the officer',4),(940,196,'Follow-up until refund order (RFD-06) is issued and credited',5),(941,197,'Refund of IGST paid on goods exported out of India',0),(942,197,'Refund of accumulated ITC on zero-rated services',1),(943,197,'Refund for supplies to Special Economic Zones (SEZ)',2),(944,197,'LUT (Letter of Undertaking) filing for export without tax payment',3),(945,198,'Identification of inverted duty situations in your supply chain',0),(946,198,'Calculation of maximum eligible refund under Rule 89(5)',1),(947,198,'RFD-01 filing with all supporting schedules',2),(948,198,'Reconciliation of ITC ledger and turnover data',3),(949,198,'Handling CA certificate requirements where applicable',4),(950,199,'Regular tracking of refund application status on the GST portal',0),(951,199,'Timely response to RFD-03 deficiency memos',1),(952,199,'Submission of additional documents requested by officer',2),(953,199,'Scheduling and attending personal hearings ',3),(954,199,'Escalation to senior officers if refund is unjustifiably delayed',4),(955,199,'Coordination with jurisdictional GST office where required',5),(956,200,'Provisional refund (60%): within 7 days of application',0),(957,200,'Final refund order: within 60 days as per GST law',1),(958,200,'Deficiency memo response: within 15 days',2),(959,200,'Interest claim if refund is delayed beyond 60 days',3),(969,203,'Assessment of your loan eligibility and credit score',0),(970,203,'Comparison of interest rates across top banks and NBFCs',1),(971,203,'Document preparation and application submission',2),(972,203,'Follow-up with lenders for faster processing',3),(973,203,'Guidance on repayment planning and EMI structuring',4),(974,204,'SBI, HDFC Bank, ICICI Bank',0),(975,204,'Bajaj Finserv, Tata Capital',1),(976,204,'Kotak Mahindra Bank, Axis Bank',2),(977,204,'NBFC partners for self-employed and non-salaried applicants',3),(978,205,'Term loans for capital expenditure',0),(979,205,'Working capital loans and overdraft facilities',1),(980,205,'Equipment and machinery finance',2),(981,205,'Invoice discounting and factoring',3),(982,205,'CGTMSE-backed collateral-free loans for MSMEs',4),(983,205,'Startup loans under government schemes (MUDRA, Stand-Up India)',5),(984,206,'Analysis of your business financial statements',0),(985,206,'Identification of eligible loan products',1),(986,206,'Preparation of business plan and projections',2),(987,206,'Application submission and follow-up',3),(988,206,'Loan documentation and disbursement coordination',4),(989,207,'Eligibility assessment based on income and credit score',0),(990,207,'Comparison of rates from SBI, HDFC, LIC HFL, and others',1),(991,207,'Documentation support for salaried and self-employed buyers',2),(992,207,'Processing fee negotiation with lenders',3),(993,207,'Guidance on Section 80C and Section 24 tax deductions on home loan',4),(994,208,'Recording of sales, purchases, receipts, and payments',0),(995,208,'Accounts payable and receivable management',1),(996,208,'Ledger maintenance and trial balance preparation',2),(997,208,'Vendor and customer reconciliation',3),(998,208,'Expense categorisation for tax optimisation',4),(999,209,'Monthly Profit & Loss (P&L) statement',0),(1000,209,'Balance Sheet and Net Worth statement',1),(1001,209,'Cash Flow statement and cash position report',2),(1002,209,'Debtor and creditor ageing reports',3),(1003,209,'Budget vs actual variance analysis',4),(1004,209,'Department-wise or product-wise profitability reports',5),(1005,210,'Monthly, quarterly, or as-needed reporting',0),(1006,210,'Delivered in Excel, PDF, or dashboard formats',1),(1007,210,'Video walkthrough or call available for complex reports',2),(1008,211,'GST-compliant invoice and billing format setup',0),(1009,211,'Classification of all transactions under correct GST heads',1),(1010,211,'Monthly input-output register preparation',2),(1011,211,'GSTR-1 and GSTR-3B preparation and filing',3),(1012,211,'ITC reconciliation with GSTR-2B every month',4),(1013,211,'GST payable calculation and challan generation',5),(1014,212,'GST data flows directly from your accounting software',0),(1015,212,'No duplicate data entry — single source of truth',1),(1016,212,'Real-time GST liability visibility',2),(1017,212,'Year-end data readiness for GSTR-9 annual return',3),(1018,213,'Current account and savings account statements',0),(1019,213,'Multiple bank account reconciliation',1),(1020,213,'Identification of outstanding cheques and deposits',2),(1021,213,'Detection of bank charges, interest, and error entries',3),(1022,213,'Reconciliation of UPI, NEFT, RTGS, and online payment entries',4),(1023,213,'Cash flow reconciliation across accounts',5),(1024,214,'Monthly salary calculation including allowances and deductions',0),(1025,214,'TDS on salary (Form 16 at year-end)',1),(1026,214,'PF (EPF) and ESI contribution computation and filing',2),(1027,214,'Professional Tax deduction and payment',3),(1028,214,'Payslip generation and distribution',4),(1029,214,'Full-and-final settlement for exiting employees',5),(1030,215,'Statutory books of accounts maintenance (Cash Book, Ledger, Journal)',0),(1031,215,'TDS deduction, payment, and return filing (Form 24Q, 26Q)',1),(1032,215,'Professional Tax compliance and payment',2),(1033,215,'Audit support — preparation of schedules and supporting documents',3),(1034,215,'Retention of financial records as per Companies Act / IT Act requirements',4),(1035,216,'Invoice register (sales and purchase)',0),(1036,216,'Expense vouchers and approval records',1),(1037,216,'Asset register and depreciation schedule',2),(1038,216,'Employee expense claims and reimbursement records',3),(1039,216,'Statutory payment challans and acknowledgements',4),(1211,255,'Minimum 2 directors (maximum 15)',0),(1212,255,'Minimum 2 shareholders (maximum 200)',1),(1213,255,'At least one director must be a resident of India',2),(1214,255,'Registered office address required in India',3),(1215,255,'Digital Signature Certificates (DSC) for all directors',4),(1216,256,'Only one member / shareholder required',0),(1217,256,'Nominee director mandatory at the time of incorporation',1),(1218,256,'Limited liability protection for the sole owner',2),(1219,256,'Separate legal entity from the owner',3),(1220,256,'Lower compliance burden compared to Pvt Ltd',4),(1221,257,'Name reservation via RUN',0),(1222,257,'DSC and DIN application for the sole director',1),(1223,257,'MoA and AoA preparation with nominee details',2),(1224,257,'SPICe+ form filing',3),(1225,257,'Certificate of Incorporation issued by MCA',4),(1226,258,'Mandatory conversion to Pvt Ltd if turnover exceeds ₹2 crore',0),(1227,258,'Voluntary conversion permitted after 2 years of incorporation',1),(1228,259,'Partners\' personal assets are protected from business debts',0),(1229,259,'No minimum capital requirement',1),(1230,259,'Lower ROC compliance compared to Pvt Ltd',2),(1231,259,'Flexible profit-sharing arrangement between partners',3),(1232,259,'No requirement for audits if turnover below ₹40 lakh',4),(1233,260,'Minimum 2 designated partners required',0),(1234,260,'At least one partner must be a resident of India',1),(1235,260,'LLP Agreement defining rights and duties of partners',2),(1236,260,'DPIN (Designated Partner Identification Number) for all designated partners',3),(1237,261,'Annual return (Form 11) filing',0),(1238,261,'Statement of accounts (Form 8) filing',1),(1239,261,'LLP Agreement filing if amended',2),(1240,261,'Income tax return filing (ITR-5)',3),(1241,262,'Minimum 2 partners, maximum 20 partners',0),(1242,262,'Governed by a Partnership Deed',1),(1243,262,'Partners share unlimited liability (unless LLP)',2),(1244,262,'Relatively simple formation and dissolution process',3),(1245,262,'Income taxed in the hands of the firm at flat 30%',4),(1246,263,'Drafting of Partnership Deed on stamp paper',0),(1247,263,'Filing application with the Registrar of Firms',1),(1248,263,'Submission of required documents and fees',2),(1249,263,'Certificate of Registration issued by RoF',3),(1250,264,'Collateral-free loans under CGTMSE scheme',0),(1251,264,'Lower interest rates on business loans',1),(1252,264,'Priority sector lending from banks',2),(1253,264,'Subsidies on ISO certification and patent fees',3),(1254,264,'Protection against delayed payments (MSME )',4),(1255,264,'Eligibility for government tenders reserved for MSME',5),(1256,265,'Micro: Investment ≤ ₹1 Cr & Turnover ≤ ₹5 Cr',0),(1257,265,'Small: Investment ≤ ₹10 Cr & Turnover ≤ ₹50 Cr',1),(1258,265,'Medium: Investment ≤ ₹50 Cr & Turnover ≤ ₹250 Cr',2),(1259,266,'PAN and Aadhar-based online registration',0),(1260,266,'Classification as Micro, Small, or Medium',1),(1261,266,'Registration Certificate issued instantly',2),(1262,266,'GST and bank account integration guidance',3),(1263,267,'PAN for individuals (Indian residents and NRIs)',0),(1264,267,'PAN for Hindu Undivided Families (HUF)',1),(1265,267,'PAN for Partnership Firms and LLPs',2),(1266,267,'PAN for Private Limited Companies and OPCs',3),(1267,267,'PAN for Trusts, AOPs, and other entities',4),(1268,268,'Correction of name, date of birth, or father\'s name',0),(1269,268,'Address update in PAN records',1),(1270,268,'Change of signature or photograph',2),(1271,268,'Linking of PAN with Aadhar',3),(1272,268,'Duplicate PAN surrender and amalgamation',4),(1273,269,'Identity proof (Aadhar card / Passport / Voter ID)',0),(1274,269,'Address proof (utility bill / bank statement)',1),(1275,269,'Date of birth proof',2),(1276,269,'Photograph (passport size)',3),(1277,269,'Business registration proof (for entity PAN)',4),(1278,270,'Employers deducting TDS on salaries (Section 192)',0),(1279,270,'Businesses deducting TDS on contractor, professional, or rent payments',1),(1280,270,'Companies deducting TDS on interest, dividends, or royalties',2),(1281,270,'Buyers of immovable property deducting TDS under Section 194IA',3),(1282,270,'Any entity required to file TDS or TCS returns',4),(1283,271,'Form 49B preparation and verification',0),(1284,271,'Online application on NSDL / UTI portal',1),(1285,271,'TAN allotment in 7–10 working days',2),(1286,271,'Registration on TRACES portal for TDS filing',3),(1287,271,'Guidance on first TDS challan payment',4),(1288,272,'Quarterly TDS return filing (Form 24Q / 26Q / 27Q / 27EQ)',0),(1289,272,'Issuance of TDS certificates (Form 16 / 16A)',1),(1290,272,'Reconciliation with 26AS of deductees',2),(1291,272,'Correction of TDS returns if required',3),(1292,273,'All employers with salaried staff in applicable states',0),(1293,273,'Self-employed professionals (doctors, lawyers, CAs, etc.)',1),(1294,273,'Freelancers and consultants earning above threshold',2),(1295,273,'All companies, LLPs, and firms with employees',3),(1296,274,'Professional Finlorax Employer Registration (PTEC & PTRC)',0),(1297,274,'Monthly or quarterly PT deduction from employee salaries',1),(1298,274,'Challan generation and online PT payment',2),(1299,274,'Annual return filing with the PT department',3),(1300,274,'Enrolment certificate for self-employed professionals',4),(1301,275,'Up to ₹21,000/month: Nil',0),(1302,275,'₹21,001 to ₹30,000/month: ₹135 per half-year',1),(1303,275,'₹30,001 to ₹45,000/month: ₹315 per half-year',2),(1304,275,'₹45,001 to ₹60,000/month: ₹690 per half-year',3),(1305,275,'Above ₹60,000/month: ₹1,095 per half-year',4),(1306,276,'Basic Registration: Annual turnover below ₹12 lakh',0),(1307,276,'State License: Turnover ₹12 lakh to ₹20 crore',1),(1308,276,'Central License: Turnover above ₹20 crore or multi-state operations',2),(1309,277,'Restaurants, hotels, and cloud kitchens',0),(1310,277,'Food manufacturers and processors',1),(1311,277,'Importers and exporters of food products',2),(1312,277,'Catering businesses and canteens',3),(1313,277,'Online food delivery platforms and aggregators',4),(1314,278,'Identity and address proof of proprietor/partners/directors',0),(1315,278,'Business registration proof',1),(1316,278,'List of food products to be handled',2),(1317,278,'Proof of premises (rent agreement / NOC)',3),(1318,278,'Food safety management system plan (for central license)',4),(1319,279,'One-time registration — valid for the lifetime of the business',0),(1320,279,'No renewal required (annual update on DGFT portal)',1),(1321,279,'Required for customs clearance of imports and exports',2),(1322,279,'Needed for receiving foreign currency payments',3),(1323,279,'Mandatory for availing export incentives like MEIS / RoDTEP',4),(1324,280,'PAN card of business entity',0),(1325,280,'Aadhar card of proprietor / authorised signatory',1),(1326,280,'Cancelled cheque or bank certificate',2),(1327,280,'Digital signature (for online application)',3),(1328,280,'Business registration proof',4),(1329,281,'All shops, retail outlets, and commercial establishments',0),(1330,281,'Offices and corporate workplaces',1),(1331,281,'Warehouses and storage facilities',2),(1332,281,'Entertainment and recreational establishments',3),(1333,282,'Legal proof of business existence at the premises',0),(1334,282,'Required to open a current bank account',1),(1335,282,'Ensures compliance with state labour laws',2),(1336,282,'Mandatory for obtaining other business licenses',3),(1337,282,'Protects employer and employee rights',4),(1338,283,'PAN card and Aadhar of proprietor / authorised signatory',0),(1339,283,'Business registration proof (if available)',1),(1340,283,'Proof of business address (rent agreement / NOC from owner)',2),(1341,283,'Details of employees (number and categories)',3),(1342,283,'Photograph of the establishment / shop front',4),(1343,284,'Manufacturing units employing 10+ workers (with power)',0),(1344,284,'Manufacturing units employing 20+ workers (without power)',1),(1345,284,'Any premises involved in a manufacturing process covered under the Factories Act',2),(1346,284,'Units processing raw materials into finished goods',3),(1347,285,'Plan approval from the Chief Inspector of Factories',0),(1348,285,'Site approval for the proposed factory premises',1),(1349,285,'Factory Registration Certificate under the Factories Act',2),(1350,285,'Annual renewal of the factory license',3),(1351,285,'Amendment approval for change of occupier or manager',4),(1352,286,'Application form duly filled by the occupier',0),(1353,286,'Site plan and factory layout drawings',1),(1354,286,'List of machinery and plant details',2),(1355,286,'Proof of ownership or lease of premises',3),(1356,286,'Details of manufacturing process and products',4),(1357,286,'Stability certificate from a licensed structural engineer',5),(1358,287,'Annual renewal before expiry',0),(1359,287,'Maintenance of statutory registers under the Factories Act',1),(1360,287,'Compliance with health, safety, and welfare provisions',2),(1361,287,'Factory Inspector visit compliance and record-keeping',3),(1362,288,'Installation of fire extinguishers as per IS standards',0),(1363,288,'Fire alarm and detection systems',1),(1364,288,'Sprinkler systems (for high-risk premises)',2),(1365,288,'Emergency exit signage and lighting',3),(1366,288,'Fire hose reels and hydrant systems',4),(1367,288,'Fire safety evacuation plan displayed prominently',5),(1368,289,'Hotels, lodges, and guest houses',0),(1369,289,'Hospitals, nursing homes, and clinics',1),(1370,289,'Schools, colleges, and educational institutions',2),(1371,289,'Shopping malls, multiplexes, and theatres',3),(1372,289,'Factories and industrial units',4),(1373,289,'Warehouses and large storage facilities',5),(1374,289,'High-rise residential and commercial buildings',6),(1375,290,'Fire safety audit and gap assessment of your premises',0),(1376,290,'Guidance on mandatory fire safety equipment installation',1),(1377,290,'Preparation and submission of Fire NOC application',2),(1378,290,'Coordination with the Fire Department for inspection',3),(1379,290,'Follow-up until NOC is issued',4),(1380,290,'Annual renewal assistance',5),(1381,291,'Brand name and business name',0),(1382,291,'Company logo and design',1),(1383,291,'Product names and packaging',2),(1384,291,'Slogans and taglines',3),(1385,291,'Domain names and characters',4),(1386,292,'Trademark search to check for conflicts',0),(1387,292,'Application filing on IP India portal',1),(1388,292,'Examination by the Trade Marks Registry',2),(1389,292,'Publication in the Trade Marks Journal',3),(1390,293,'Legal protection against infringement',0),(1391,293,'Right to sue for damages if copied',1),(1392,293,'Brand credibility and market exclusivity',2),(1393,293,'Licensing and franchising rights',3),(1394,293,'Asset value for fundraising and acquisitions',4),(1395,294,'Class 2 DSC: For income tax and ROC filings',0),(1396,294,'Class 3 DSC: For e-tendering, e-procurement, and court filings',1),(1397,294,'DGFT DSC: For import/export code applications',2),(1398,295,'MCA21 company and LLP filings',0),(1399,295,'Income Tax e-filing and TDS returns',1),(1400,295,'GST registration and filings',2),(1401,295,'E-tendering on government portals',3),(1402,295,'EPFO and ESIC filings',4);
/*!40000 ALTER TABLE `service_item_detail_section_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_item_detail_sections`
--

DROP TABLE IF EXISTS `service_item_detail_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_item_detail_sections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_detail_id` int NOT NULL,
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `body` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `item_detail_id` (`item_detail_id`),
  CONSTRAINT `service_item_detail_sections_ibfk_1` FOREIGN KEY (`item_detail_id`) REFERENCES `service_item_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=296 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_item_detail_sections`
--

LOCK TABLES `service_item_detail_sections` WRITE;
/*!40000 ALTER TABLE `service_item_detail_sections` DISABLE KEYS */;
INSERT INTO `service_item_detail_sections` VALUES (69,41,'Who Needs to File?',NULL,0),(70,41,'What We Do for You',NULL,1),(71,42,'Benefits of HUF Tax Filing',NULL,0),(72,42,'Our HUF Services',NULL,1),(73,43,'Our Filing Services Cover',NULL,0),(74,43,'Why Choose Finlorax?',NULL,1),(75,44,'Corporate Tax Services',NULL,0),(76,44,'Value-Added Services',NULL,1),(77,45,'Key Compliance Areas',NULL,0),(78,46,'Services for Institutional Entities',NULL,0),(79,47,'Tax Planning Strategies We Offer',NULL,0),(80,47,'Year-Round Advisory Support',NULL,1),(81,48,'Our Advance Tax Services',NULL,0),(171,89,'Who Needs GST Registration?',NULL,0),(172,89,'Documents Required',NULL,1),(173,89,'Our Process',NULL,2),(174,90,'Types of Amendments We Handle',NULL,0),(175,91,'Returns We File',NULL,0),(176,91,'Our Filing Process',NULL,1),(177,92,'What Timely Compliance Covers',NULL,0),(178,92,'Benefits of Staying Compliant',NULL,1),(179,92,'Our Compliance Calendar Management',NULL,2),(180,93,'Types of Reconciliation We Perform',NULL,0),(181,93,'Our Reconciliation Process',NULL,1),(182,93,'Why Reconciliation Matters',NULL,2),(183,94,'What ITC Eligibility Analysis Covers',NULL,0),(184,94,'Common ITC Errors We Prevent',NULL,1),(185,95,'ITC Maximization Strategies',NULL,0),(186,95,'Vendor Management for ITC',NULL,1),(187,96,'Types of ITC Errors We Correct',NULL,0),(188,96,'Our Correction Process',NULL,1),(189,97,'Types of Notices We Handle',NULL,0),(190,97,'Our Response Process',NULL,1),(191,98,'Types of Assessments We Support',NULL,0),(192,98,'Documentation We Prepare',NULL,1),(193,99,'Replies We Draft For',NULL,0),(194,99,'Our Reply Drafting Approach',NULL,1),(195,100,'Situations Where Refund Arises',NULL,0),(196,100,'Our Refund Process',NULL,1),(197,101,'Export Refund Options',NULL,0),(198,101,'Inverted Duty Structure Refunds',NULL,1),(199,102,'Our Follow-Up Activities',NULL,0),(200,102,'Timelines We Target',NULL,1),(203,104,'How We Help',NULL,0),(204,104,'Top Lenders We Work With',NULL,1),(205,105,'Loan Types We Support',NULL,0),(206,105,'Our Consultation Process',NULL,1),(207,106,'Our Home Loan Services',NULL,0),(208,107,'What We Handle',NULL,0),(209,108,'Reports We Prepare',NULL,0),(210,108,'Delivery & Frequency',NULL,1),(211,109,'What the GST Process Includes',NULL,0),(212,109,'Integration with Your Books',NULL,1),(213,110,'What We Reconcile',NULL,0),(214,111,'Our Payroll Services Cover',NULL,0),(215,112,'Compliance We Manage',NULL,0),(216,112,'Documentation We Maintain',NULL,1),(255,129,'Private Limited Company under Companies Act, 2013',NULL,0),(256,130,'Key Features of OPC',NULL,0),(257,130,'Registration Process',NULL,1),(258,130,'Conversion Rules',NULL,2),(259,131,'Advantages of LLP',NULL,0),(260,131,'Registration Requirements',NULL,1),(261,131,'Post-Registration Filings',NULL,2),(262,132,'Key Features',NULL,0),(263,132,'Registration Process',NULL,1),(264,133,'Benefits of MSME Registration',NULL,0),(265,133,'Eligibility Criteria',NULL,1),(266,133,'Our Registration Process',NULL,2),(267,134,'New PAN Applications',NULL,0),(268,134,'PAN Corrections & Updates',NULL,1),(269,134,'Documents Required',NULL,2),(270,135,'Who Needs a TAN?',NULL,0),(271,135,'Our TAN Registration Process',NULL,1),(272,135,'Post-TAN Compliance',NULL,2),(273,136,'Who Needs to Register?',NULL,0),(274,136,'Our Professional Finlorax Services',NULL,1),(275,136,'Tamil Nadu PT Slab (Illustrative)',NULL,2),(276,137,'Types of FSSAI License',NULL,0),(277,137,'Who Needs It?',NULL,1),(278,137,'Documents Required',NULL,2),(279,138,'Key Facts About IEC',NULL,0),(280,138,'Documents Required',NULL,1),(281,139,'Who Needs This License?',NULL,0),(282,139,'Benefits of Registration',NULL,1),(283,139,'Documents Required',NULL,2),(284,140,'Who Needs a Factory License?',NULL,0),(285,140,'Approvals Involved',NULL,1),(286,140,'Documents Required',NULL,2),(287,140,'Ongoing Compliance',NULL,3),(288,141,'Fire Safety Requirements',NULL,0),(289,141,'Who Needs a Fire NOC?',NULL,1),(290,141,'Our Fire NOC Process',NULL,2),(291,142,'What Can Be Trademarked?',NULL,0),(292,142,'Registration Process',NULL,1),(293,142,'Benefits of Trademark Registration',NULL,2),(294,143,'Types of DSC',NULL,0),(295,143,'Uses of DSC',NULL,1);
/*!40000 ALTER TABLE `service_item_detail_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_item_details`
--

DROP TABLE IF EXISTS `service_item_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_item_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `photo` text COLLATE utf8mb4_unicode_ci,
  `photo_alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `badge` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `subheading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `intro` text COLLATE utf8mb4_unicode_ci,
  `cta` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `item_id` (`item_id`),
  CONSTRAINT `service_item_details_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `service_detail_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=144 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_item_details`
--

LOCK TABLES `service_item_details` WRITE;
/*!40000 ALTER TABLE `service_item_details` DISABLE KEYS */;
INSERT INTO `service_item_details` VALUES (41,172,'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=800&q=80','Individual tax filing','Income Tax Filing','Income Tax Filing for Individuals','Hassle-free ITR filing tailored to your income profile','Filing your Income Tax Return is a legal obligation and a financial opportunity. At Finlorax Associates, we make individual ITR filing simple, accurate, and stress-free — ensuring you claim every deduction you are entitled to while staying fully compliant.','Get your ITR filed today — accurately and on time.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(42,173,'https://images.unsplash.com/photo-1600880292203-757bb62b4baf?w=800&q=80','HUF tax filing','HUF Tax Filing','HUF Income Tax Returns','Maximize your family\'s tax benefits through the HUF structure','A Hindu Undivided Family (HUF) is a unique tax entity that allows families to save significant tax by splitting income between the individual and the HUF. Finlorax Associates specialises in setting up and managing HUF accounts with complete compliance.','Talk to our experts about structuring your HUF for maximum savings.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(43,174,'https://images.unsplash.com/photo-1568992687947-868a62a9f521?w=800&q=80','LLP tax filing','Firm & LLP Filing','Tax Filing for Firms & LLPs','Complete income tax compliance for partnership firms and LLPs','Partnership firms and LLPs have distinct tax obligations compared to individual taxpayers. Our team handles your annual return filing, partner remuneration, and capital gains reporting with precision and timeliness.','Ensure your firm\'s tax compliance is handled by experts.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(44,175,'https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=800&q=80','Corporate tax filing','Corporate Tax','Corporate Income Tax Filing','End-to-end tax compliance for Private Limited and Public Companies','Corporate tax compliance in India involves stringent deadlines and complex calculations. Finlorax Associates provides comprehensive corporate tax services — from return filing to advance tax planning — ensuring your company meets every statutory requirement.','Keep your company tax-compliant and penalty-free.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(45,176,'https://images.unsplash.com/photo-1521791136064-7986c2920216?w=800&q=80','AOP BOI filing','AOP / BOI Filing','ITR Filing for AOP & BOI','Specialised tax filing for collective entities','Associations of Persons and Bodies of Individuals are taxed as separate entities under the Income Tax Act. Our specialists ensure proper income allocation, tax computation at the applicable slab rates, and timely e-filing for these unique structures.','Get expert help with your AOP or BOI tax return.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(46,177,'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800&q=80','Institutional tax filing','Institutional Tax','Tax Filing for Institutional Entities','Compliance solutions for local bodies and juridical persons','Local authorities, trusts, municipalities, and other juridical persons have specific tax obligations. Finlorax Associates provides expert guidance to navigate complex provisions and ensure accurate, compliant returns for these entities.','Ensure compliance for your institutional entity.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(47,178,'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=800&q=80','Tax planning','Tax Advisory','Strategic Tax Planning & Advisory','Legally minimize your tax liability with expert planning','Tax planning is not just about saving money — it is about making smart financial decisions throughout the year. Our advisors analyse your complete financial picture to design strategies that are fully compliant with Indian tax laws while maximising your after-tax returns.','Start planning your taxes early — every rupee saved matters.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(48,179,'https://images.unsplash.com/photo-1554224154-26032ffc0d07?w=800&q=80','Advance tax','Advance Tax','Advance Tax Calculation & Payment','Avoid interest and penalties with accurate advance tax management','Advance tax must be paid in instalments throughout the year if your estimated tax liability exceeds ₹10,000. Our team calculates the precise amount due at each instalment date and ensures timely payment to avoid Section 234B/234C interest charges.','Never face a surprise tax bill — plan your advance tax with us.','2026-04-22 09:56:10','2026-04-22 09:56:10'),(89,264,'https://images.unsplash.com/photo-1507679799987-c73779587ccf?w=800&q=80','GST registration','GST Registration','New GST Registration','Get your GSTIN quickly and correctly','GST registration is mandatory for businesses exceeding the turnover threshold or engaged in inter-state supply. Finlorax Associates handles your entire registration process — from document preparation to GSTIN activation — ensuring zero errors and fast approval.','Get your GST registration done in 3–7 working days.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(90,265,'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=800&q=80','GST amendments','GST Amendments','GST Registration Amendments','Update your GST details accurately and on time','Any change in your business details — address, partners, business name, or nature — must be updated in your GST registration within 15 days. Our team handles all amendment applications swiftly to keep your registration current and compliant.','Update your GST details before it becomes a compliance issue.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(91,266,'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800&q=80','GST return filing','GST Returns','GST Return Filing & Compliance','On-time filing of all GST returns — GSTR-1, 3B, 9 and more','GST return filing is a monthly, quarterly, and annual obligation. Missing deadlines invites late fees and interest. Our dedicated GST team manages your complete return filing calendar so you never miss a due date.','Never pay a GST late fee again — let us handle it.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(92,267,'https://images.unsplash.com/photo-1568234928966-359c35dd8327?w=800&q=80','GST compliance','GST Compliance','Timely GST Compliance Management','Stay ahead of every GST deadline — without the stress','GST compliance is an ongoing obligation that goes far beyond filing returns. It requires constant monitoring of due dates, regulatory updates, and portal changes. Finlorax Associates acts as your dedicated compliance partner — tracking every deadline, communicating changes, and ensuring your business is always in good standing with the GST authorities.','Let us manage your GST compliance calendar — completely.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(93,268,'https://images.unsplash.com/photo-1543286386-713bdd548da4?w=800&q=80','GST reconciliation','GST Reconciliation','GST Return Reconciliation','Identify and correct mismatches before they become penalties','GST reconciliation ensures that your filed returns match your books of accounts and the data reported by your suppliers. Unreconciled mismatches can lead to denial of Input Tax Credit, notices from the department, and financial losses. Finlorax Associates performs thorough reconciliation to keep your GST position accurate and clean.','Get your GST returns reconciled accurately — avoid costly mismatches.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(94,269,'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?w=800&q=80','ITC eligibility','ITC Advisory','Input Tax Credit (ITC) Eligibility Analysis','Claim only what you are entitled to — accurately and legally','Input Tax Credit (ITC) is one of the most significant benefits of GST — but it comes with complex eligibility conditions. Claiming ineligible ITC can result in reversal demands, interest, and penalties. Our GST specialists conduct a thorough eligibility analysis to ensure you claim every rupee of legitimate credit while avoiding any exposure.','Get an ITC eligibility review done before your next GST filing.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(95,270,'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?w=800&q=80','Maximize ITC','ITC Optimization','Maximizing Your Input Tax Credit','Recover every rupee of eligible ITC legally and efficiently','Many businesses unknowingly leave significant ITC unclaimed due to procedural gaps, poor vendor compliance, or lack of awareness. Finlorax Associates helps you build a systematic ITC maximization strategy — reducing your net GST outflow and improving cash flow.','Stop leaving ITC on the table — let us maximise your credits.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(96,271,'https://images.unsplash.com/photo-1554224155-1696413565d3?w=800&q=80','ITC reconciliation','ITC Reconciliation','ITC Reconciliation & Error Correction','Fix mismatches and incorrect ITC claims before they escalate','ITC mismatches between your books and the GST portal are one of the leading causes of GST notices. Whether due to supplier non-filing, data entry errors, or timing differences — unresolved mismatches invite scrutiny and penalties. Finlorax Associates identifies, investigates, and corrects ITC errors systematically.','Correct your ITC position before a notice arrives.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(97,272,'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=800&q=80','GST notice handling ','GST Notices','GST Notice Handling & Query Resolution','Respond to GST notices accurately and on time','Receiving a GST notice can be stressful — but the right response can resolve most issues without penalty. Finlorax Associates provides prompt, professional handling of all types of GST notices and queries, ensuring your responses are accurate, well-documented, and submitted within due dates.','Received a GST notice? Contact us immediately — we will handle it.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(98,273,'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=800&q=80','GST assessment','GST assessment','GST Assessment Support & Documentation','Expert representation and documentation during GST assessments','GST assessments — whether self-assessment, scrutiny, or departmental audit — require meticulous documentation and accurate data. Finlorax Associates provides comprehensive support throughout the assessment process, ensuring your records are in order and your position is well-defended.','Face your GST assessment with confidence — we will prepare you.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(99,274,'https://images.unsplash.com/photo-1586282391129-76a6df230234?w=800&q=80','Reply drafting','GST Reply','GST Reply Drafting & Submission','Professionally drafted replies that protect your interests','A poorly worded reply to a GST notice can worsen your situation. Finlorax Associates drafts clear, legally sound, and evidence-backed replies to all GST notices, show cause notices, and audit queries — ensuring your position is communicated effectively to the authorities.','Do not respond to a GST notice without expert help — contact us.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(100,275,'https://images.unsplash.com/photo-1579621970588-a35d0e7ab9b6?w=800&q=80','GST refund','GST refund','GST Refund Application Processing','Recover your blocked GST credits and excess tax paid','GST refunds can arise from excess tax payments, zero-rated exports, inverted duty structures, or deemed exports. The refund process involves precise documentation and portal filings. Finlorax Associates manages the entire refund application lifecycle — from eligibility assessment to credit receipt.','Do not let your GST refund stay stuck — let us process it.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(101,276,'https://images.unsplash.com/photo-1578575437130-527eed3abbec?w=800&q=80','Export GST refund','Export / Inverted Duty','Export Refunds & Inverted Duty Structure Refunds','Specialized refund services for exporters and manufacturers','Exporters and businesses with inverted duty structures (where input tax rate exceeds output tax rate) accumulate significant ITC that cannot be utilised — leading to blocked working capital. Finlorax Associates specialises in recovering these refunds quickly and accurately.','Unlock your blocked GST credits — file your refund claim today.','2026-04-22 10:50:48','2026-04-22 10:50:48'),(102,277,'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800&q=80','GST department follow-up','Refund Follow-Up','Departmental Follow-Up for GST Refunds','Persistent and professional follow-up until your refund is credited','Filing a refund application is just the first step. GST refunds often get delayed due to pending verification, deficiency memos, or officer queries. Finlorax Associates provides active follow-up with the GST department — both online and offline — to ensure your refund moves through the process as quickly as possible.','Stop chasing the department yourself — we will do it for you','2026-04-22 10:50:48','2026-04-22 10:50:48'),(104,282,'https://images.unsplash.com/photo-1579621970588-a35d0e7ab9b6?w=800&q=80','Personal Loan','Personal Loan','Personal Loan Assistance','Get the funds you need with the right lender at the right rate','Whether it\'s a medical emergency, wedding expenses, travel, or home renovation — a personal loan can bridge your financial gaps instantly. Finlorax Associates helps you identify the best lender, prepare your documents, and get approval faster.','Apply through Finlorax and get better rates.','2026-04-22 11:04:22','2026-04-22 11:04:22'),(105,283,'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800&q=80','Business Loan','Business Loan','Business Loan Consultation','Fund your growth with the right business financing','Every business needs capital to grow. Whether you need funds for working capital, equipment purchase, office expansion, or new product launch — our loan specialists help you identify the best-fit financing option and navigate the approval process smoothly.','Get expert guidance on your business loan today.','2026-04-22 11:04:22','2026-04-22 11:04:22'),(106,284,'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800&q=80','Home Loan','Home Loan','Home Loan Guidance','Navigate the home buying process with confidence','Buying a home is one of the biggest financial decisions of your life. Our home loan advisors guide you through every step — from choosing the right lender to understanding tax benefits on your EMIs — ensuring you get the best deal available.','Make your dream home a reality — talk to our advisor today.','2026-04-22 11:04:22','2026-04-22 11:04:22'),(107,286,'https://images.unsplash.com/photo-1554224155-1696413565d3?w=800&q=80','Bookkeeping','Bookkeeping','Bookkeeping & Day-to-Day Accounting','Accurate financial records maintained by certified accountants','Proper bookkeeping is the foundation of a healthy business. Our certified accountants maintain accurate, up-to-date financial records using leading accounting software — giving you real-time visibility into your finances and ensuring you are always audit-ready.','Hand over your books to us — focus on running your business.','2026-04-22 11:22:22','2026-04-22 11:22:22'),(108,287,'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=800&q=80','Financial reporting MIS','Financial reporting MIS','Financial Reporting & MIS','Timely, accurate management reports to drive better decisions','Numbers tell the story of your business — but only if presented clearly and on time. Finlorax Associates prepares comprehensive financial reports and Management Information System (MIS) statements that give business owners and management a clear view of performance, cash flow, and profitability.','Get clear financial visibility — request a sample MIS report','2026-04-22 11:22:22','2026-04-22 11:22:22'),(109,288,'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800&q=80','GST process outsourcing','GST Outsourcing','GST Process Outsourcing','End-to-end GST management as part of your accounting package','For businesses that outsource their accounting to us, we handle the full GST process as an integrated part of financial management — ensuring that every transaction is correctly classified for GST, ITC is maximized, and returns are filed on time.','Simplify your GST — outsource the entire process to us.','2026-04-22 11:22:22','2026-04-22 11:22:22'),(110,289,'https://images.unsplash.com/photo-1563986768494-4dee2763ff3f?w=800&q=80','Bank reconciliation','Bank Reconciliation','Bank Reconciliation','Ensure your books match your bank — every month, without fail','Bank reconciliation is the process of matching your cashbook or accounting records with your bank statement to identify discrepancies, outstanding entries, and errors. Regular bank reconciliation is a fundamental control that prevents fraud, catches mistakes, and ensures accurate financial reporting.','Never have a reconciliation backlog again — we keep it current.','2026-04-22 11:22:22','2026-04-22 11:22:22'),(111,290,'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800&q=80','Payroll','Payroll','Payroll Processing & Support','Accurate and compliant payroll management for your team','Managing payroll involves far more than just paying salaries. Finlorax Associates handles complete payroll processing — from salary computation to PF, ESI, and professional tax compliance — ensuring your employees are paid correctly and on time, every time.','Let us handle your payroll so you can focus on your people.','2026-04-22 11:22:22','2026-04-22 11:22:22'),(112,291,'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=800&q=80','Compliance documentation','Compliance documentation','Accounting Compliance & Documentation','Stay audit-ready with properly maintained financial records','Compliance in accounting goes beyond filing returns — it means maintaining proper books, retaining records for the statutory period, and ensuring every financial document is correctly prepared and preserved. Finlorax Associates manages your compliance documentation as part of our outsourced accounting service.','Keep your compliance in order — let us maintain your records.','2026-04-22 11:22:22','2026-04-22 11:22:22'),(129,322,'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=800&q=80','Private Limited Company Registration','Company Registration','Private Limited Company Registration','Incorporate your Pvt Ltd company with complete end-to-end support','A Private Limited Company is the most preferred business structure in India for startups and growing businesses. It offers limited liability protection, easier access to funding, and professional credibility. Our Finlorax Associates helps you register your company under the Companies Act, 2013 — handling everything from name approval to Certificate of Incorporation.','Start your company registration today — certificates in 7–10 working days.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(130,323,'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=800&q=80','OPC Registration','OPC Registration','One Person Company (OPC) Registration','The perfect structure for solo entrepreneurs seeking limited liability','A One Person Company allows a single entrepreneur to operate a corporate entity with limited liability protection. It combines the benefits of a sole proprietorship with the legal protection of a private limited company — the best of both worlds for individual business owners.','Register your OPC and protect your personal assets today.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(131,324,'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&q=80','LLP Registration','LLP Registration','LLP Registration','Flexible partnership with the protection of limited liability','A Limited Liability Partnership combines the operational flexibility of a partnership with the limited liability protection of a company. It is ideal for professionals, consultants, and small businesses who want a formal structure without the heavy compliance burden of a Private Limited Company.','Set up your LLP with Finlorax — done in 10–15 working days.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(132,325,'https://images.unsplash.com/photo-1600880292089-90a7e086ee0c?w=800&q=80','Partnership Firm','Partnership Registration','Partnership Firm Registration','Formalise your business partnership with a legally binding deed','A partnership firm is one of the oldest and simplest forms of business organisation in India. Governed by the Indian Partnership Act, 1932, it allows two or more individuals to share profits and manage a business together. Registration provides legal recognition and enforceability of the partnership deed.','Get your partnership firm registered today.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(133,326,'https://images.unsplash.com/photo-1565043666747-69f6646db940?w=800&q=80','MSME Registration','MSME ','MSME Registration','Unlock government benefits and schemes for your small business','MSME Registration (formerly Udyog Aadhar) is mandatory for businesses seeking MSME status under the Micro, Small and Medium Enterprises Development Act. It unlocks access to government subsidies, priority lending, tax exemptions, and tender preferences.','Register your business as MSME and access government support today.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(134,327,'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=800&q=80','PAN Registration','PAN Card','PAN Registration & Corrections','Apply for a new PAN or correct errors in your existing one','A Permanent Account Number (PAN) is a mandatory requirement for all financial and tax-related transactions in India. Whether you need a new PAN for yourself, your business, or your company — or you need to correct errors in an existing PAN — Finlorax Associates handles the entire process accurately and quickly.','Get your PAN applied or corrected — processed in 7–15 working days.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(135,328,'https://images.unsplash.com/photo-1607863680198-23d4b2565df0?w=800&q=80','TAN Registration','TAN Registration','TAN Registration','Get your Tax Deduction Account Number for TDS compliance','A Tax Deduction Account Number (TAN) is mandatory for any person or entity responsible for deducting Tax at Source (TDS) or collecting Tax at Source (TCS). Without a valid TAN, TDS payments and returns cannot be filed, exposing the deductor to penalties. Finlorax Associates handles your TAN application swiftly.','Register your TAN and stay compliant with TDS obligations.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(136,329,'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=800&q=80','Professional Tax','Professional Tax','Professional Tax Registration','Comply with state-level Professional Tax obligations','Professional Tax is a state-level tax levied on individuals engaged in professions, trades, callings, and employment. It is mandatory for employers to deduct Professional Tax from employee salaries and remit it to the state government. Finlorax Associates handles registration, deduction, payment, and return filing for businesses across Tamil Nadu and other states.','Register for Professional Tax and stay compliant with state obligations.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(137,330,'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800&q=80','FSSAI License','FSSAI License','FSSAI Food License','Mandatory compliance for all food businesses in India','The FSSAI (Food Safety and Standards Authority of India) license is mandatory for all businesses engaged in food manufacturing, processing, storage, distribution, and catering. Operating without a valid FSSAI license can result in heavy penalties and business closure.','Get your FSSAI license and operate your food business legally.','2026-04-22 13:10:16','2026-04-22 13:10:16'),(138,331,'https://images.unsplash.com/photo-1578575437130-527eed3abbec?w=800&q=80','Import Export Code','IEC Registration','Import Export Code (IEC) Registration','Your gateway to global trade','The Import Export Code (IEC) is a 10-digit code issued by the DGFT (Directorate General of Foreign Trade) and is mandatory for any business or individual importing goods into India or exporting goods from India. Without an IEC, customs clearance and foreign remittances cannot be processed.','Register your IEC and start trading globally.','2026-04-22 13:10:17','2026-04-22 13:10:17'),(139,332,'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800&q=80','Shop Establishment License','Shop & Establishment','Shop & Establishment','Mandatory registration for all commercial establishments','Your brand is your most valuable asset. Trademark registration gives you the The Shop and Establishment Act License is one of the first legal registrations required when you start a business or open a physical office or shop. It is governed by state laws and is mandatory for all commercial establishments — including offices, shops, restaurants, hotels, and entertainment venues. Finlorax Associates handles the entire registration process seamlessly.','Get your Shop & Establishment License — start operating legally.','2026-04-22 13:10:17','2026-04-22 13:10:17'),(140,333,'https://images.unsplash.com/photo-1513828583688-c52646db42da?w=800&q=80','Factory License','Factory License','Factory License Registration','Mandatory compliance under the Factories Act, 1948','Any premises employing 10 or more workers with power, or 20 or more workers without power, in a manufacturing process is classified as a factory under the Factories Act, 1948. A Factory License is mandatory before commencing operations and must be renewed annually. Finlorax Associates assists you through the entire licensing process.','Get your Factory License and commence manufacturing legally.','2026-04-22 13:10:17','2026-04-22 13:10:17'),(141,334,'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&q=80','Fire NOC License','Fire NOC License','Fire NOC License','Mandatory fire safety clearance for commercial and industrial premises','A Fire License or Fire NOC (No Objection Certificate) is issued by the State Fire Department and is mandatory for hotels, hospitals, schools, shopping malls, factories, warehouses, and large commercial buildings. It certifies that the premises comply with fire safety standards — protecting lives, property, and ensuring legal operation.','Get your Fire NOC and ensure your premises are legally compliant.','2026-04-22 13:10:17','2026-04-22 13:10:17'),(142,335,'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?w=800&q=80','Trademark Registration','Trademark Registration','Trademark Registration','Protect your brand identity across India','Your brand is your most valuable asset. Trademark registration gives you the exclusive legal right to use your brand name, logo, or tagline — preventing others from copying or misusing your identity. Finlorax Associates handles the complete trademark application and follow-up process.','Protect your brand — file your trademark today','2026-04-22 13:10:17','2026-04-22 13:10:17'),(143,336,'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=800&q=80','Digital Signature','Digital Signature','Digital Signature','Authenticate your digital documents legally and securely','A Digital Signature Certificate (DSC) is the electronic equivalent of a physical signature. It is mandatory for filing MCA forms, income tax returns, GST applications, and many other government portal submissions. Finlorax Associates provides Class 2 and Class 3 DSC with quick delivery.','Get your DSC delivered in 1–2 working days.','2026-04-22 13:10:17','2026-04-22 13:10:17');
/*!40000 ALTER TABLE `service_item_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `detail_intro` text COLLATE utf8mb4_unicode_ci,
  `accent_color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '#c9a84c',
  `bg_gradient` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'linear-gradient(135deg, #0b1e3d 0%, #122648 100%)',
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (11,'?','Income Tax Filing & Advisory Services','We provide accurate and reliable Income Tax Return (ITR) filing services tailored for individuals, professionals, and businesses.','We provide accurate and reliable Income Tax Return (ITR) filing services tailored for individuals, professionals, and businesses. Our expert team ensures full compliance with the latest tax laws while helping you maximize your savings.','#c9a84c','linear-gradient(135deg, #1a2a0e 0%, #2d4a18 100%)',1,1,'2026-04-22 04:44:52','2026-04-22 05:19:13'),(12,'?','GSTs & Indirect Tax Services','We offer end-to-end GSTs and Indirect Tax services to ensure your business remains compliant while optimizing tax efficiency.','GST Compliance & Advisory Services. We offer end-to-end GST and Indirect Tax services to ensure your business remains compliant while optimizing tax efficiency. Our expert team assists with registration, filing, advisory, and representation before tax authorities.','#3b9eff','linear-gradient(135deg, #0a1e38 0%, #0f2f5a 100%)',2,1,'2026-04-22 04:44:52','2026-04-22 06:42:44'),(13,'?','Financial & Accounting Outsourcing','We provide end-to-end accounting and financial outsourcing services to help you manage your finances efficiently.','Smart Accounting Support for Growing Businesses. We provide end-to-end accounting and financial outsourcing services to help you manage your finances efficiently while focusing on your core business operations. Our expert team ensures accuracy, compliance, and timely reporting at every stage.','#9b59b6','linear-gradient(135deg, #1a0a2e 0%, #2e1060 100%)',3,1,'2026-04-22 04:44:52','2026-04-22 05:19:13'),(14,'?','Business Registration & Liaison Services','We provide complete business registration and legal setup services to help you establish your entity smoothly and compliantly.','Start Your Business with Confidence. We provide complete business registration and legal setup services to help you establish your entity smoothly and compliantly. From choosing the right structure to final registration, we handle everything end-to-end.','#e74c3c','linear-gradient(135deg, #2e0a0a 0%, #5a1010 100%)',4,1,'2026-04-22 04:44:52','2026-04-22 05:19:13'),(15,'?','Loan Support Services','We provide comprehensive loan support services to help you navigate the borrowing process with ease and confidence.','Secure Your Financial Future. We offer tailored loan support services to assist you in securing the financing you need for your business or personal goals. Our team provides guidance throughout the application process, ensuring a smooth and successful outcome.','#3498db','linear-gradient(135deg, #0d2b45 0%, #1e5a8c 100%)',5,1,'2026-04-22 04:44:52','2026-04-22 05:19:13');
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stats`
--

DROP TABLE IF EXISTS `stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `icon_file` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `num` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stats`
--

LOCK TABLES `stats` WRITE;
/*!40000 ALTER TABLE `stats` DISABLE KEYS */;
INSERT INTO `stats` VALUES (1,'support_icon.png','200+','Happy Customers',0,1),(2,'review.png','4.6','Google Rating',1,1),(3,'customer.png','15+','Expert Staff',2,1),(4,'achievement.png','5+','Years Experience',3,1),(5,'support_icon.png','200+','Happy Customers',1,1),(6,'review.png','4.6','Google Rating',2,1),(7,'customer.png','5+','Expert Staff',3,1),(8,'achievement.png','5+','Years Experience',4,1);
/*!40000 ALTER TABLE `stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `testimonials` (
  `id` int NOT NULL AUTO_INCREMENT,
  `quote` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `initial_char` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'It was an overwhelming experience to have been associated with TaxTeam. Mr. Thyagarajan and his team ensured all approvals were obtained on time and was just a call away for any assistance.','Dr. Navneeth Selvan','CEO, Threos Healthcare Pvt Ltd','N',0,1,'2026-04-21 09:57:03','2026-04-21 09:57:03'),(2,'They have adequate staff to attend various customers. We have disciplined ourselves in grey areas after associating with them due to their regular and periodical advice and support.','S. Radhakrishnan','Director, RSA Mining & Equipment','R',1,1,'2026-04-21 09:57:03','2026-04-21 09:57:03'),(3,'Working with TaxTeam for almost a Decade. Excellent team, timely follow-up. Committed and dedicated CEO Mr. Thiyagarajan — very patient and humble. Glad to be associated.','Kiran Kakarla','CEO, Terminal Contacts','K',2,1,'2026-04-21 09:57:03','2026-04-21 09:57:03'),(4,'Finlorax Associates handled our Income Tax filing with complete accuracy and professionalism. Their guidance helped us save significantly while ensuring full compliance with current tax regulations.','Ramesh Kumar',' ','R',1,1,'2026-04-21 12:01:47','2026-04-21 12:01:47'),(5,'We rely on Finlorax for all our GST compliance and filings. Their team is highly responsive, keeps us updated with changes, and ensures everything is submitted on time without errors.','Priya Sharma',' ','A',2,1,'2026-04-21 12:01:47','2026-04-21 12:01:47'),(6,'Their accounting and financial outsourcing services have streamlined our operations. From bookkeeping to payroll, everything is handled efficiently, allowing us to focus on growing our business.','Arun Raj','','K',3,1,'2026-04-21 12:01:47','2026-04-21 12:01:47');
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `why_features`
--

DROP TABLE IF EXISTS `why_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `why_features` (
  `id` int NOT NULL AUTO_INCREMENT,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `why_features`
--

LOCK TABLES `why_features` WRITE;
/*!40000 ALTER TABLE `why_features` DISABLE KEYS */;
INSERT INTO `why_features` VALUES (1,'?','Cost-Effective Solutions','Expert services at competitive rates — quality solutions that fit your budget without compromise.',0,1),(2,'?','Client-Centric Approach','Personalized investment strategies tailored to your financial goals with optimal returns and risk management.',1,1),(3,'?','Save Your Money','Smart tax-saving strategies today lead to a secure financial future and a solid safety net for tomorrow.',2,1),(4,'⏱️','Timely & Accurate Delivery','We pride ourselves on meeting every deadline — filings and compliance always submitted on time.',3,1),(5,'?','Cost-Effective Solutions','Expert services at competitive rates — quality solutions that fit your budget without compromise.',1,1),(6,'?','Client-Centric Approach','Personalized investment strategies tailored to your financial goals with optimal returns and risk management.',2,1),(7,'?','Save Your Money','Smart tax-saving strategies today lead to a secure financial future and a solid safety net for tomorrow.',3,1),(8,'⏱️','Timely & Accurate Delivery','We pride ourselves on meeting every deadline — filings and compliance always submitted on time.',4,1);
/*!40000 ALTER TABLE `why_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `why_stats`
--

DROP TABLE IF EXISTS `why_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `why_stats` (
  `id` int NOT NULL AUTO_INCREMENT,
  `num` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `why_stats`
--

LOCK TABLES `why_stats` WRITE;
/*!40000 ALTER TABLE `why_stats` DISABLE KEYS */;
INSERT INTO `why_stats` VALUES (1,'200+','Happy Clients Served',0,1),(2,'4.6 ★','Google Rating',1,1),(3,'5+ Years','Industry Experience',2,1),(4,'100%','On-Time Filing Rate',3,1),(5,'200+','Happy Clients Served',1,1),(6,'4.6 ★','Google Rating',2,1),(7,'5+ Years','Industry Experience',3,1),(8,'100%','On-Time Filing Rate',4,1);
/*!40000 ALTER TABLE `why_stats` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-24  9:24:56
