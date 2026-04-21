package model;

import java.sql.Date;

public class PhieuMuon {
    private int maPM;
    private int maSV;
    private int maSach;
    private String maTT;
    private Date ngay;
    private boolean traSach;
    private double tienThue;
    
    // Thông tin JOIN
    private String tenSinhVien;
    private String tenSach;
    private String tenThuThu;
    
    public PhieuMuon() {}
    
    public PhieuMuon(int maPM, int maSV, int maSach, String maTT, Date ngay, boolean traSach, double tienThue) {
        this.maPM = maPM;
        this.maSV = maSV;
        this.maSach = maSach;
        this.maTT = maTT;
        this.ngay = ngay;
        this.traSach = traSach;
        this.tienThue = tienThue;
    }
    
    public int getMaPM() { return maPM; }
    public void setMaPM(int maPM) { this.maPM = maPM; }
    
    public int getMaSV() { return maSV; }
    public void setMaSV(int maSV) { this.maSV = maSV; }
    
    public int getMaSach() { return maSach; }
    public void setMaSach(int maSach) { this.maSach = maSach; }
    
    public String getMaTT() { return maTT; }
    public void setMaTT(String maTT) { this.maTT = maTT; }
    
    public Date getNgay() { return ngay; }
    public void setNgay(Date ngay) { this.ngay = ngay; }
    
    public boolean isTraSach() { return traSach; }
    public void setTraSach(boolean traSach) { this.traSach = traSach; }
    
    public double getTienThue() { return tienThue; }
    public void setTienThue(double tienThue) { this.tienThue = tienThue; }
    
    public String getTenSinhVien() { return tenSinhVien; }
    public void setTenSinhVien(String tenSinhVien) { this.tenSinhVien = tenSinhVien; }
    
    public String getTenSach() { return tenSach; }
    public void setTenSach(String tenSach) { this.tenSach = tenSach; }
    
    public String getTenThuThu() { return tenThuThu; }
    public void setTenThuThu(String tenThuThu) { this.tenThuThu = tenThuThu; }
}