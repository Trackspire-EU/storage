-- App identifiers of a mobile site: iOS bundle ID and/or Android package name, at most one per platform,
-- with the App Store / Google Play listing they were verified against.
-- An identifier belongs to one site only; the comparison ignores case (collation).
CREATE TABLE `site_app_identifiers`
(
    `site_id`    int                      NOT NULL,
    `platform`   enum ('ios','android')   NOT NULL,
    `identifier` varchar(253)             NOT NULL,
    -- Store listing found for the identifier; all NULL while the app is not (yet) public in the store
    `app_name`    varchar(255)            DEFAULT NULL,
    `icon_url`    varchar(1024)           DEFAULT NULL,
    `store_url`   varchar(1024)           DEFAULT NULL,
    `verified_at` datetime                DEFAULT NULL,
    `created_at` datetime                 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`site_id`, `platform`),
    UNIQUE KEY `uq_site_app_identifiers_identifier` (`identifier`),
    CONSTRAINT `fk_site_app_identifiers_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
