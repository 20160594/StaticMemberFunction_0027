#include <iostream>
using namespace std;

class Mahasiswa { //membuat class mahasiswa

public:
    static int nim; //deklarasi variabel static yaitu variabel nim
    //deklarasi variabel member
    int id;
    string nama;

    //deklarasi prosedur setID() dan printAll()
    void setID();
    void printAll();

    //pembuatan constructor Mahasiswa dengan parameter pnama
    Mahasiswa(string pnama) :nama(pnama) {
        setID();
    }
};

int Mahasiswa::nim = 10; //inisialisasi variabel static nim

void Mahasiswa::setID() { //prosedur setID() untuk memberikan nilai pada variabel id
    id = nim; //variabel id diisi dengan nilai variabel static nim
    nim++; //variabel static nim ditambah 1 setiap kali prosedur setID() dipanggil
}

void Mahasiswa::printAll() {
    
    cout << "ID: " << id << endl;
    cout << "Nama: " << nama << endl;
    cout << endl;
};

int main() {
    Mahasiswa mhs1("Tia Kurnia"); 
    Mahasiswa mhs2("Asroni"); 
    Mahasiswa mhs3("Andi Kurniawan"); 
    Mahasiswa mhs4("Joko Purbo");

//memanggil prosedur printAll()
    mhs1.printAll();  
    mhs2.printAll(); 
    mhs3.printAll(); 
    mhs4.printAll(); 

    return 0;
    
}