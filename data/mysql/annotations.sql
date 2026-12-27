CREATE TABLE `annotations`
(
    `annotation_id` int          NOT NULL AUTO_INCREMENT,
    `site_id`       int          NOT NULL,
    -- Calendar day as the user picked it, not a point in time, so it stays on the same day in every time zone
    `annotated_on`  date         NOT NULL,
    `label`         varchar(100) NOT NULL,
    `created_by`    char(8)               DEFAULT NULL,
    `created_at`    datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`    datetime              DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`annotation_id`),
    KEY `idx_annotations_site_day` (`site_id`, `annotated_on`),
    CONSTRAINT `fk_annotations_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
