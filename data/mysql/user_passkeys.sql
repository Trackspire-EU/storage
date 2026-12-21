CREATE TABLE `user_passkeys`
(
    `id`                int UNSIGNED AUTO_INCREMENT NOT NULL,
    `user_id`           char(8)                     NOT NULL,
    `credential_id`     varchar(255)                NOT NULL,
    `credential_record` text                        NOT NULL,
    `name`              varchar(100)                NOT NULL,
    `created_at`        datetime                    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `last_used_at`      datetime                             DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_user_passkeys_credential_id` (`credential_id`),
    KEY `idx_user_passkeys_user_id` (`user_id`),
    CONSTRAINT `fk_user_passkeys_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
