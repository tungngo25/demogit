package model;

public class Sach {
    private int maSach;
    private int maLoai;
    private String tenSach;
    private String moTa;
    private String anhBia;
    private double giaThue;
    private String tenLoai; // Để JOIN với bảng LoaiSach
    
    public Sach() {}
    
    public Sach(int maSach, int maLoai, String tenSach, String moTa, String anhBia, double giaThue) {
        this.maSach = maSach;
        this.maLoai = maLoai;
        this.tenSach = tenSach;
        this.moTa = moTa;
        this.anhBia = anhBia;
        this.giaThue = giaThue;
    }
    
    public int getMaSach() { return maSach; }
    public void setMaSach(int maSach) { this.maSach = maSach; }
    
    public int getMaLoai() { return maLoai; }
    public void setMaLoai(int maLoai) { this.maLoai = maLoai; }
    
    public String getTenSach() { return tenSach; }
    public void setTenSach(String tenSach) { this.tenSach = tenSach; }
    
    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }
    
    public String getAnhBia() { return anhBia; }
    public void setAnhBia(String anhBia) { this.anhBia = anhBia; }
    
    public double getGiaThue() { return giaThue; }
    public void setGiaThue(double giaThue) { this.giaThue = giaThue; }
    
    public String getTenLoai() { return tenLoai; }
    public void setTenLoai(String tenLoai) { this.tenLoai = tenLoai; }
}