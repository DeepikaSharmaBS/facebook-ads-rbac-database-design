SHOW TABLES;
SELECT * FROM 01_facebook_ads LIMIT 10;
SELECT COUNT(*) FROM 01_facebook_ads;
ALTER TABLE 01_facebook_ads MODIFY date DATE;
ALTER TABLE 01_facebook_ads MODIFY impressions INT;
ALTER TABLE 01_facebook_ads MODIFY clicks INT;
ALTER TABLE 01_facebook_ads MODIFY spend DOUBLE;
ALTER TABLE 01_facebook_ads MODIFY conversions INT;
ALTER TABLE 01_facebook_ads MODIFY video_views INT;
ALTER TABLE 01_facebook_ads MODIFY engagement_rate DOUBLE;
ALTER TABLE 01_facebook_ads MODIFY reach INT;
ALTER TABLE 01_facebook_ads MODIFY frequency DOUBLE;
SELECT * FROM 01_facebook_ads LIMIT 20;
SELECT COUNT(*) AS rows_loaded FROM 01_facebook_ads;
ALTER TABLE 01_facebook_ads
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;
CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE scopes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  type ENUM('platform','group','event','page') NOT NULL,
  reference_id INT NULL,
  INDEX (type, reference_id)
);

CREATE TABLE user_role_assignments (
  user_id INT NOT NULL,
  role_id INT NOT NULL,
  scope_id INT NOT NULL,
  PRIMARY KEY (user_id, role_id, scope_id),
  FOREIGN KEY (role_id) REFERENCES roles(id),
  FOREIGN KEY (scope_id) REFERENCES scopes(id)
);
INSERT INTO roles (name)
VALUES ('admin'), ('moderator'), ('member'), ('organizer');
RENAME TABLE 01_facebook_ads TO facebook_ads;
ALTER TABLE facebook_ads
ADD COLUMN scope_id INT,
ADD FOREIGN KEY (scope_id) REFERENCES scopes(id);
INSERT INTO scopes (type, reference_id)
SELECT DISTINCT 'page', NULL
FROM facebook_ads;
CREATE TABLE pages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  page_name VARCHAR(255) UNIQUE
);
INSERT INTO pages (page_name)
SELECT DISTINCT page_name FROM facebook_ads;
DESCRIBE facebook_ads;
SHOW TABLES;
SELECT * FROM facebook_ads LIMIT 10;
INSERT INTO pages (page_name)
SELECT DISTINCT campaign_name
FROM facebook_ads;
DELETE FROM scopes WHERE type = 'page';
INSERT INTO scopes (type, reference_id)
SELECT 'page', id
FROM pages;
INSERT INTO scopes (type, reference_id)
SELECT 'page', p.id
FROM pages p
LEFT JOIN scopes s
  ON s.type = 'page' AND s.reference_id = p.id
WHERE s.id IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE facebook_ads fa
JOIN pages p
  ON fa.campaign_name = p.page_name
JOIN scopes s
  ON s.type = 'page' AND s.reference_id = p.id
SET fa.scope_id = s.id;
SELECT COUNT(*) AS unmapped
FROM facebook_ads
WHERE scope_id IS NULL;
SHOW TABLES;
SELECT * FROM pages;
SELECT * FROM scopes WHERE type = 'page';
SELECT id, campaign_name, scope_id
FROM facebook_ads
LIMIT 20;
SELECT 
  fa.campaign_name,
  p.page_name,
  s.id AS scope_id
FROM facebook_ads fa
JOIN scopes s ON fa.scope_id = s.id
JOIN pages p ON s.reference_id = p.id
LIMIT 20;
SELECT * FROM roles;
SELECT fa.campaign_name, fa.impressions
FROM facebook_ads fa
JOIN user_role_assignments ura 
  ON fa.scope_id = ura.scope_id;








