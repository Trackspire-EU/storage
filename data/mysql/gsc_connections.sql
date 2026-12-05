-- Google Search Console connection of a site. The OAuth tokens are encrypted with GSC_TOKEN_KEY
-- (libsodium secretbox, base64). `property_url` stays NULL until the admin picked a property.
CREATE TABLE `gsc_connections`
(
    `site_id`       int          NOT NULL,
    `access_token`  text         NOT NULL,
    `refresh_token` text         NOT NULL,
    `expires_at`    datetime     NOT NULL,
    -- e.g. `sc-domain:example.com` or `https://www.example.com/`
    `property_url`  varchar(255)          DEFAULT NULL,
    `connected_by`  char(8)               DEFAULT NULL,
    `created_at`    datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`site_id`),
    CONSTRAINT `fk_gsc_connections_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
