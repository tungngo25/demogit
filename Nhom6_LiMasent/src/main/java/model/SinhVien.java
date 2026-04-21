package model;

public class SinhVien {
    private int maSV;
    private String hoTen;
    private int namSinh;
    private String username;
    private String password;
    
    // Constructors
    public SinhVien() {}
    
    public SinhVien(int maSV, String hoTen, int namSinh, String username, String password) {
        this.maSV = maSV;
        this.hoTen = hoTen;
        this.namSinh = namSinh;
        this.username = username;
        this.password = password;
    }
    
    // Getters and Setters
    public int getMaSV() { return maSV; }
    public void setMaSV(int maSV) { this.maSV = maSV; }
    
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    
    public int getNamSinh() { return namSinh; }
    public void setNamSinh(int namSinh) { this.namSinh = namSinh; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}