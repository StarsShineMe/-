import com.example.JDBC.dao.registeredsDao;
import com.example.JDBC.dao.userDao;

import java.sql.SQLException;
import java.util.Scanner;

public class
main {
    static userDao dao = new userDao();
    static registeredsDao res = new registeredsDao();

    public static void main(String[] args) throws SQLException {
        // 创建Scanner对象，用于接收用户输入
        Scanner scanner = new Scanner(System.in);

        // 提示用户输入需要执行的数量
        System.out.println("请输入执行的条数：");
        int num = scanner.nextInt();  // 接收输入的数字

        // 根据用户输入执行相应的addRegistered
        if (num >= 1) res.addRegistered("赵彩霞", 31, "骨科", "李医生", "13997462834", "2024-12-29 14:30:00", 135.65F);
        if (num >= 2) res.addRegistered("刘建华", 45, "内科", "王医生", "13876243921", "2024-12-30 09:00:00", 220.45F);
        if (num >= 3) res.addRegistered("张婷婷", 29, "妇科", "李医生", "13785123675", "2024-12-30 10:15:00", 180.00F);
        if (num >= 4) res.addRegistered("黄明杰", 52, "眼科", "陈医生", "13985347654", "2024-12-30 11:00:00", 150.20F);
        if (num >= 5) res.addRegistered("王雪梅", 38, "耳鼻喉科", "周医生", "13648792367", "2024-12-30 13:30:00", 160.75F);
        if (num >= 6) res.addRegistered("李强", 33, "口腔科", "杨医生", "13798765432", "2024-12-30 15:00:00", 200.50F);
        if (num >= 7) res.addRegistered("孙丽华", 40, "皮肤科", "吴医生", "13856320984", "2024-12-30 16:00:00", 145.00F);
        if (num >= 8) res.addRegistered("陈勇", 50, "心脏科", "赵医生", "13987654321", "2024-12-30 17:30:00", 250.00F);

        // 关闭Scanner对象
        scanner.close();
    }
}