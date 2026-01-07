package dto;
/**
 *
 * @author HP
 */
public class UserDTO {

    String bloodgroup, pincode, district, tablename, tableemail, tablephonenumber;

    public UserDTO(String tablename,String tableemail,String tablephonenumber, String pincode) {
        
        this.pincode = pincode;
        this.tablename = tablename;
        this.tableemail = tableemail;
        this.tablephonenumber = tablephonenumber;
    }

    public String getBloodgroup() {
        return bloodgroup;
    }

    public void setBloodgroup(String bloodgroup) {
        this.bloodgroup = bloodgroup;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getTablename() {
        return tablename;
    }

    public void setTablename(String tablename) {
        this.tablename = tablename;
    }

    public String getTableemail() {
        return tableemail;
    }

    public void setTableemail(String tableemail) {
        this.tableemail = tableemail;
    }

    public String getTablephonenumber() {
        return tablephonenumber;
    }

    public void setTablephonenumber(String tablephonenumber) {
        this.tablephonenumber = tablephonenumber;
    }
}
