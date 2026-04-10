package com.prj301.config;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import javax.sql.DataSource;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class DBConfig {

    private static HikariDataSource dataSource;

    static {
        try {
            Properties props = new Properties();
            InputStream is = DBConfig.class.getClassLoader()
                                           .getResourceAsStream("db.properties");
            props.load(is);

            HikariConfig config = new HikariConfig();
            
            // THÊM DÒNG NÀY ĐỂ ÉP HIKARI LOAD ĐÚNG DRIVER CỦA SQL SERVER
            config.setDriverClassName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            
            config.setJdbcUrl(props.getProperty("db.url"));
            config.setUsername(props.getProperty("db.username"));
            config.setPassword(props.getProperty("db.password"));
            config.setMaximumPoolSize(Integer.parseInt(props.getProperty("db.pool.size")));
            config.setConnectionTimeout(30000);
            config.setIdleTimeout(600000);
            config.setMaxLifetime(1800000);

            dataSource = new HikariDataSource(config);
        } catch (IOException e) {
            throw new RuntimeException("Không thể load db.properties", e);
        }
    }

    public static DataSource getDataSource() {
        return dataSource;
    }

    public static java.sql.Connection getConnection() throws Exception {
        return dataSource.getConnection();
    }
}
