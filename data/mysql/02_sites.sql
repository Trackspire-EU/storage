CREATE TABLE `sites`
(
    `site_id`                 int          NOT NULL,
    `organization_id`         varchar(8)   NOT NULL,
    `name`                    varchar(255) NOT NULL,
    -- `web` is identified by `domain`, `mobile` by its rows in `site_app_identifiers`
    `type`                    enum ('web','mobile') NOT NULL DEFAULT 'web',
    -- Mobile sites keep their first app identifier here as a display name
    `domain`                  varchar(255) NOT NULL,
    `created_at`              datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at`              datetime              DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
    `created_by`              varchar(255)          DEFAULT NULL,

    `public`                  tinyint(1)   NOT NULL DEFAULT '0',
    `block_bots`              tinyint(1)   NOT NULL DEFAULT '1',

    -- Traffic the site drops: IPs (single, CIDR or range), countries, ASNs, path and hostname globs,
    -- query parameters (`name` or `name=glob`) and user agent substrings
    `excluded_ips`            json         NOT NULL DEFAULT (json_array()),
    `excluded_countries`      json         NOT NULL DEFAULT (json_array()),
    `excluded_asns`           json         NOT NULL DEFAULT (json_array()),
    `excluded_paths`          json         NOT NULL DEFAULT (json_array()),
    `excluded_query_params`   json         NOT NULL DEFAULT (json_array()),
    `excluded_hostnames`      json         NOT NULL DEFAULT (json_array()),
    `excluded_user_agents`    json         NOT NULL DEFAULT (json_array()),

    `web_vitals`              tinyint(1)   NOT NULL DEFAULT '0',
    `track_errors`            tinyint(1)   NOT NULL DEFAULT '0',
    `track_outbound`          tinyint(1)   NOT NULL DEFAULT '1',
    `track_url_params`        tinyint(1)   NOT NULL DEFAULT '1',
    `track_initial`           tinyint(1)   NOT NULL DEFAULT '1',
    `track_spa_navigation`    tinyint(1)   NOT NULL DEFAULT '1',
    `track_ip`                tinyint(1)   NOT NULL DEFAULT '0',
    `track_button_clicks`     tinyint(1)   NOT NULL DEFAULT '0',
    `track_copy`              tinyint(1)   NOT NULL DEFAULT '0',
    `track_form_interactions` tinyint(1)   NOT NULL DEFAULT '0',
    `track_heatmap`           tinyint(1)   NOT NULL DEFAULT '0',
    -- On by default: the visitor hash then changes every UTC day, so visitors are not recognised across days
    `salt_user_ids`           tinyint(1)   NOT NULL DEFAULT '1'
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;

ALTER TABLE `sites`
    ADD PRIMARY KEY (`site_id`);

ALTER TABLE `sites`
    MODIFY `site_id` int NOT NULL AUTO_INCREMENT;

ALTER TABLE `sites`
    ADD CONSTRAINT `fk_sites_organization`
        FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`organization_id`) ON DELETE CASCADE;
