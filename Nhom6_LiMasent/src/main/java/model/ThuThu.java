package model;

public class ThuThu {
    private String maTT;
    private String hoTen;
    private String username;
    private String password;
    
    public ThuThu() {}
    
    public ThuThu(String maTT, String hoTen, String username, String password) {
        this.maTT = maTT;
        this.hoTen = hoTen;
        this.username = username;
        this.password = password;
    }
    
    public String getMaTT() { return maTT; }
    public void setMaTT(String maTT) { this.maTT = maTT; }
    
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}