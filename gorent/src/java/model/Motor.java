/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Panji
 */
public class Motor extends Kendaraan {
    private String jenisMotor;
    private int kapasitasMesin;
    private String jenisBahanBakar;
    
    public Motor() {
        super();
        this.setTipe("Motor");
    }
    
    public Motor(String nama, String platNomor, Double hargaPerHari,
                 String jenisMotor, int kapasitasMesin, String jenisBahanBakar) {
        super(nama, "Motor", platNomor, hargaPerHari);
        this.jenisMotor = jenisMotor;
        this.kapasitasMesin = kapasitasMesin;
        this.jenisBahanBakar = jenisBahanBakar;
    }
    
    public String getJenisMotor() { return jenisMotor; }
    public void setJenisMotor(String jenisMotor) { this.jenisMotor = jenisMotor; }
    public int getKapasitasMesin() { return kapasitasMesin; }
    public void setKapasitasMesin(int kapasitasMesin) { 
        this.kapasitasMesin = kapasitasMesin; 
    }
    public String getJenisBahanBakar() { return jenisBahanBakar; }
    public void setJenisBahanBakar(String jenisBahanBakar) { 
        this.jenisBahanBakar = jenisBahanBakar; 
    }
    
    @Override
    public void toggleKetersediaan() {
        this.setTersedia(!this.getTersedia());
    }
    
    @Override
    public Double hitungHarga(int hari) {
        double total = this.getHargaPerHari() * hari;
        if (hari > 7) total = total * 0.85;
        return total;
    }
}
