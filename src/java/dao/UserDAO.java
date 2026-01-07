package dao;

import db.DBConnector;
import dto.UserDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author HP
 */
public class UserDAO {

    public List<UserDTO> selectAllDonor(String bloodgroup, String district) {

        List<UserDTO> donors = new ArrayList<>();

        try {
            Statement st = DBConnector.getStatement();

            String query = "SELECT name,email,pincode,phonenumber FROM register WHERE bloodgroup='" + bloodgroup + "' && district='" + district + "'";
            ResultSet rs = st.executeQuery(query);

            while (rs.next()) {
                String tablename = rs.getString(1);
                String tableemail = rs.getString(2);
                String pincode = rs.getString(3);
                String tablephonenumber = rs.getString(4);

                donors.add(new UserDTO(tablename, tableemail, tablephonenumber, pincode));

                System.out.println(tablename + " " + tableemail + " " + tablephonenumber);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return donors;
    }
}
