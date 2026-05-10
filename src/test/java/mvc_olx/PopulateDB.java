package mvc_olx;

import java.io.File;
import java.nio.file.Files;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Statement;

public class PopulateDB {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/mvc_olx?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
        String user = "root";
        String password = "Girish@1257";

        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            System.out.println("Connected to MySQL database");

            try (Statement stmt = conn.createStatement()) {
                stmt.execute("INSERT IGNORE INTO customer (id, name, mobile, gender, password, age, wallet, address) VALUES (1, 'Admin Seller', 9999999999, 'Male', 'admin', 30, 0, 'Admin Address')");
                stmt.execute("DELETE FROM product WHERE bought = 0 AND sold = 1"); // Clear previous dummy products
                System.out.println("Cleared previous dummy products");
            }

            String basePath = "C:\\Users\\sgiri\\.gemini\\antigravity\\brain\\ec2a66b3-d2a3-4209-ae54-d26dd3a2a49c\\";
            byte[] imgIphone = Files.readAllBytes(new File(basePath + "iphone_product_1778313172192.png").toPath());
            byte[] imgSamsung = Files.readAllBytes(new File(basePath + "samsung_product_1778313488155.png").toPath());
            byte[] imgMacbook = Files.readAllBytes(new File(basePath + "macbook_product_1778313572583.png").toPath());
            byte[] imgDell = Files.readAllBytes(new File(basePath + "dell_laptop_product_1778313694493.png").toPath());
            byte[] imgSony = Files.readAllBytes(new File(basePath + "sony_camera_product_1778313796918.png").toPath());
            byte[] imgIpad = Files.readAllBytes(new File(basePath + "ipad_product_1778313838248.png").toPath());

            Object[][] categories = {
                {"iPhone", imgIphone, 60000.0},
                {"Samsung Galaxy", imgSamsung, 50000.0},
                {"MacBook Pro", imgMacbook, 120000.0},
                {"Dell XPS", imgDell, 100000.0},
                {"Sony Alpha Camera", imgSony, 150000.0},
                {"iPad Pro", imgIpad, 80000.0},
                {"Nintendo Switch", imgSony, 25000.0}, // fallback image
                {"PlayStation 5", imgDell, 50000.0}, // fallback image
                {"Xbox Series X", imgMacbook, 45000.0}, // fallback image
                {"AirPods Pro", imgIphone, 20000.0} // fallback image
            };

            String sql = "INSERT INTO product (name, price, image, imageType, bought, sold) VALUES (?, ?, ?, 'image/png', 0, 1)";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                int count = 0;
                for (int i = 1; i <= 10; i++) {
                    for (Object[] cat : categories) {
                        count++;
                        pstmt.setString(1, cat[0] + " (Edition " + i + ")");
                        pstmt.setDouble(2, (Double) cat[2] + (i * 1500.0)); // Increase price slightly per edition
                        pstmt.setBytes(3, (byte[]) cat[1]);
                        pstmt.addBatch();
                    }
                }
                
                int[] results = pstmt.executeBatch();
                System.out.println("Inserted " + results.length + " products with images successfully.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
