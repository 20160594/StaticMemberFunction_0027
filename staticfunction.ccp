#include <iostream>
#include <string> //menyertakan library string
using namespace std;

class Mahasiswa {

private:    
    static int nim;
public:
    int id;
    string nama;

    void setID();
    void printAll();

    //pembuatan static function
    static void setNim(int pnim) {
        nim = pnim;
    }
    static int getNim() {
        return nim;
    }

    Mahasiswa(string pnama) {
        nama = pnama;
        setID();
    }
};

//pendefinisial prosedur - prosedur diluar class
void Mahasiswa::setID() {
    id = ++nim;
}

void Mahasiswa::printAll() {
    cout << "ID = " << id << endl;
    cout << "Nama = " << nama << endl;
    cout << endl;
}

int main() {
    //pembuatan object dan pemberian nilai
    Mahasiswa mhs1("Sri Dadi");