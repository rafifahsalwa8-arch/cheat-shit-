//ini nomor 1 yg simulasi kemaren, ni tentang menghitung deret bilangan berdasarkan batas yg dimasukkan pengguna
program Soal1;
uses crt;

var
  n, pilihan, i, total: integer;
begin
clrscr;
  repeat
    write('Masukkan N: ');
    readln(n);
    if (n <= 0) or (n > 100) then
      writeln('Input tidak valid! Masukkan N antara 1 - 100.');
  until (n >= 1) and (n <= 100);

  write('Kategori (1=Ganjil, 2=Genap): ');
  readln(pilihan);

  total := 0;
  i := 0;
  while i < n do
  begin
    i := i + 1;

    if (pilihan = 1) and (i mod 2 = 0) then continue;
    if (pilihan = 2) and (i mod 2 <> 0) then continue;
    if i mod 5 = 0 then continue;

    write(i, ' ');
    total := total + i;
  end;

  writeln;
  writeln('Total: ', total);
end.

//ini nomor 2 ttg array gitu 
program soal2;
uses crt;
var 
nilai: array [1..50] of integer;
n,i : integer;
tertinggi, terendah : integer;
indeksmax, indeksmin: integer;
total : integer;
rataRata: real;
begin 
clrscr;
write ('masukkan jumlah peserta:') ;
readln (n);
total := 0;
for i := 1 to n do 
begin 
write ('masukkan nilai peserta ke-', i, ':');
readln (nilai[i]);
total := total + nilai[i];
end;
tertinggi := nilai[1];
terendah := nilai[1];
indeksmax := 1;
indeksmin := 1;
for i := 2 to n do
begin
  if nilai[i] > tertinggi then
  begin
    tertinggi := nilai[i];
    indeksmax := i;
  end;
  if nilai[i] < terendah then
  begin
    terendah := nilai[i];
    indeksmin := i;
  end;
end;
rataRata := total / n;
writeln;
writeln ('nilai tertinggi:', tertinggi);
writeln ('indeks:', indeksmax);
writeln ('nilai terendah:', terendah);
writeln ('indeks:', indeksmin);
writeln ('rata-rata:', rataRata:0:2);
writeln;
writeln ('indeks peserta yg diatas rata-rata:');
for i := 1 to n do 
begin 
if nilai[i] > rataRata then
writeln (i);
end;
readln;
end.

//ini nomor 3 pake record
program soal3;
uses crt;

type
  TMahasiswa = record
    NIM: string[15];
    Nama: string[50];
    NilaiTugas: real;
    NilaiUAS: real;
    NilaiAkhir: real;
  end;

  Daftar = array[1..30] of TMahasiswa;

var
  dataMhs: Daftar;
  N, i: integer;

begin
  clrscr;

  write('Masukkan jumlah mahasiswa: ');
  readln(N);

  for i := 1 to N do
  begin
    writeln;
    writeln('Data mahasiswa ke-', i);

    write('NIM: ');
    readln(dataMhs[i].NIM);

    write('Nama: ');
    readln(dataMhs[i].Nama);

    write('Nilai tugas: ');
    readln(dataMhs[i].NilaiTugas);

    write('Nilai UAS: ');
    readln(dataMhs[i].NilaiUAS);

    dataMhs[i].NilaiAkhir :=
      0.4 * dataMhs[i].NilaiTugas +
      0.6 * dataMhs[i].NilaiUAS;
  end;

  clrscr;

  for i := 1 to N do
  begin
    writeln('NIM: ', dataMhs[i].NIM);
    writeln('Nama: ', dataMhs[i].Nama);
    writeln('Nilai Tugas: ', dataMhs[i].NilaiTugas:0:2);
    writeln('Nilai UAS: ', dataMhs[i].NilaiUAS:0:2);
    writeln('Nilai Akhir: ', dataMhs[i].NilaiAkhir:0:2);

    if dataMhs[i].NilaiAkhir >= 65 then
      writeln('Status: LULUS')
    else
      writeln('Status: TIDAK LULUS');

    writeln;
  end;

  readln;
end.    
    

    //ini nomor 4 tentang function
    program soal4;

uses crt;

function HitungFaktorial(n: integer): longint;
var
  i: integer;
  hasil: longint;
begin
  hasil := 1;

  for i := 1 to n do
    hasil := hasil * i;

  HitungFaktorial := hasil;
end;

procedure CekGanjilGenap(x: integer);
begin
  if x mod 2 = 0 then
    writeln(x, ' adalah bilangan genap')
  else
    writeln('Ini bilangan ganjil');
end;

var
  pilihan, angka: integer;

begin
  clrscr;

  writeln('===== KALKULATOR =====');
  writeln('1. Cek Ganjil/Genap');
  writeln('2. Hitung Faktorial');
  write('Masukkan pilihan: ');
  readln(pilihan);

  case pilihan of
    1:
      begin
        write('Masukkan bilangan: ');
        readln(angka);
        CekGanjilGenap(angka);
      end;

    2:
      begin
        write('Masukkan bilangan positif: ');
        readln(angka);
        writeln('Hasil faktorial: ',
          HitungFaktorial(angka));
      end;
  end;

  readln;
end. 


ini nomor 5 tentang nested loop
program PolaSegitiga;

uses crt;

var
  n, i, j: integer;

begin
  clrscr;

  write('Masukkan tinggi segitiga: ');
  readln(n);

  for i := 1 to n do
  begin
    for j := 1 to i do
    begin
      if j mod 2 = 1 then
        write('1 ')
      else
        write('0 ');
    end;

    writeln;
  end;

  readln;
end.