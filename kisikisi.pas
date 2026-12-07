//perulangan dan validasi input
program Soal1;

uses crt;

var
  n, i, total: integer;

begin
  clrscr;

  repeat
    write('Masukkan angka (1-100): ');
    readln(n);

    if (n < 1) or (n > 100) then
      writeln('Input tidak valid!');
  until (n >= 1) and (n <= 100);

  total := 0;

  for i := 1 to n do
  begin
    write(i, ' ');
    total := total + i;
  end;

  writeln;
  writeln('Total: ', total);

  readln;
end.

//array 1 dimensi 

program Soal2;

uses crt;

var
  nilai: array[1..50] of integer;
  n, i, total: integer;
  tertinggi, terendah: integer;
  rataRata: real;

begin
  clrscr;

  write('Jumlah peserta: ');
  readln(n);

  for i := 1 to n do
  begin
    write('Nilai ke-', i, ': ');
    readln(nilai[i]);
  end;

  total := 0;
  tertinggi := nilai[1];
  terendah := nilai[1];

  for i := 1 to n do
  begin
    total := total + nilai[i];

    if nilai[i] > tertinggi then
      tertinggi := nilai[i];

    if nilai[i] < terendah then
      terendah := nilai[i];
  end;

  rataRata := total / n;

  writeln;
  writeln('Total: ', total);
  writeln('Rata-rata: ', rataRata:0:2);
  writeln('Nilai tertinggi: ', tertinggi);
  writeln('Nilai terendah: ', terendah);

  readln;
end.

//function and procedure

program Soal3;

uses crt;

var
  p, l: integer;
  hasil: integer;

function Luas(p, l: integer): integer;
begin
  Luas := p * l;
end;

procedure Keliling(p, l: integer);
var
  hasil: integer;
begin
  hasil := 2 * (p + l);
  writeln('Keliling: ', hasil);
end;

begin
  clrscr;

  write('Masukkan panjang: ');
  readln(p);

  write('Masukkan lebar: ');
  readln(l);

  hasil := Luas(p, l);

  writeln('Luas: ', hasil);

  Keliling(p, l);

  readln;
end.

//record and array of record 

program Soal4;

uses crt;

type
  TMahasiswa = record
    nama: string[50];
    nim: string[15];
    nilai: integer;
  end;

var
  mhs: array[1..30] of TMahasiswa;
  n, i, total: integer;
  rataRata: real;

begin
  clrscr;

  write('Jumlah mahasiswa: ');
  readln(n);

  for i := 1 to n do
  begin
    writeln('Mahasiswa ke-', i);

    write('Nama: ');
    readln(mhs[i].nama);

    write('NIM: ');
    readln(mhs[i].nim);

    write('Nilai: ');
    readln(mhs[i].nilai);
  end;

  total := 0;

  for i := 1 to n do
  begin
    total := total + mhs[i].nilai;
  end;

  rataRata := total / n;

  writeln;
  writeln('===== DATA MAHASISWA =====');

  for i := 1 to n do
  begin
    writeln('Nama: ', mhs[i].nama);
    writeln('NIM: ', mhs[i].nim);
    writeln('Nilai: ', mhs[i].nilai);
  end;

  writeln('Total: ', total);
  writeln('Rata-rata: ', rataRata:0:2);

  readln;
end.

//repeat until and cabang case of 

program Soal5;

uses crt;

var
  pilih, a, b, hasil: integer;

begin
  clrscr;

  repeat
    writeln('===== MENU UTAMA =====');
    writeln('1. Penjumlahan');
    writeln('2. Pengurangan');
    writeln('3. Keluar');

    write('Pilih menu: ');
    readln(pilih);

    case pilih of
      1: begin
           write('Angka pertama: ');
           readln(a);

           write('Angka kedua: ');
           readln(b);

           hasil := a + b;

           writeln('Hasil: ', hasil);
         end;

      2: begin
           write('Angka pertama: ');
           readln(a);

           write('Angka kedua: ');
           readln(b);

           hasil := a - b;

           writeln('Hasil: ', hasil);
         end;

      3: writeln('Program selesai');

    else
      writeln('Pilihan tidak valid');
    end;

    writeln;

  until pilih = 3;

  readln;
end.
