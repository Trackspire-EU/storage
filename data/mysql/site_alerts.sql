-- Alerts per site: which ones are switched on and where they go besides the in-app notification.
-- Without a row all alerts of the site are off.
CREATE TABLE `site_alert_settings`
(
    `site_id`               int          NOT NULL,
    `traffic_drop_enabled`  tinyint(1)   NOT NULL DEFAULT 0,
    `traffic_spike_enabled` tinyint(1)   NOT NULL DEFAULT 0,
    `error_spike_enabled`   tinyint(1)   NOT NULL DEFAULT 0,
    `slow_lcp_enabled`      tinyint(1)   NOT NULL DEFAULT 0,
    -- Discord- oder Slack-Webhook, andere Hosts lehnt die API ab
    `webhook_url`           varchar(500)          DEFAULT NULL,
    `updated_at`            datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`site_id`),
    CONSTRAINT `fk_site_alert_settings_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

-- Sent alerts: history in the dashboard and cool-down, so the same alert is not sent every hour.
CREATE TABLE `site_alert_log`
(
    `id`           int          NOT NULL AUTO_INCREMENT,
    `site_id`      int          NOT NULL,
    `type`         varchar(32)  NOT NULL,
    `title`        varchar(255) NOT NULL,
    `message`      varchar(500) NOT NULL,
    -- UTC
    `triggered_at` datetime     NOT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_site_alert_log_site_type_time` (`site_id`, `type`, `triggered_at`),
    CONSTRAINT `fk_site_alert_log_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;
