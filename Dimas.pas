//DimasTugasBuatUTS
//Program Pascal Konversi Bilangan

program Konverisibilangan;

var
  angka, hasil: string;
  pilihanAsal, pilihanTujuan: integer;
  basisAsal, basisTujuan: integer;
  desimal: longint;

function KeDesimal(angka: string; basis: integer): longint;
var
  i, digit: integer;
  total: longint;

begin
    total := 0;
    for i := 1 to length(angka) do
    begin
    if angka [i] in ['0'..'9'] then
      digit := ord(angka[i]) - 48

    else 
        digit := ord(upcase(angka[i])) - 55;

      total := total * basis + digit;
    end;

    KeDesimal := total;
end;

function DariDesimal(angka: longint; basis: integer): string;
var
    sisa: integer;
    hasil: string;
begin
    hasil := '';

    if angka = 0 then
       hasil := '0';

    
    while angka > 0 do
    begin
        sisa := angka mod basis;

        if sisa < 10 then
            hasil := chr(sisa + 48) + hasil
        else
            hasil := chr(sisa + 55) + hasil;

            angka := angka div basis;
    end;

    DariDesimal := hasil;
end;

begin
     writeln;
     writeln('Nama : Dimas Satriani Wiratahadi');
     writeln('NPM  : 10125270');
     writeln('Tugas Konversi Nilai');
     writeln('Pascal');
     writeln;
  repeat
     writeln;
     writeln('KONVERSI BILANGAN');
     writeln('1. Desimal');
     writeln('2. Oktal');
     writeln('3. Heksadesimal');
     writeln('4. Biner');
     writeln('0. Keluar');
     writeln('Pilih jenis bilangan asal: ');
     readln(pilihanAsal);

     if (pilihanAsal >= 1) and (pilihanAsal <= 4) then
     begin 
       case pilihanAsal of
       1: basisAsal := 10;
       2: basisAsal := 8;
       3: basisAsal := 16;
       4: basisAsal := 2;
         end;

    writeln;
    writeln('MASUKKAN ANGKA: ');
    readln(angka);


    desimal := KeDesimal(angka, basisAsal);

// tujuan

      writeln('Konversi ke:');
      writeln('1. Desimal');
      writeln('2. Oktal');
      writeln('3. Heksadesimal');
      writeln('4. Biner');
      writeln('Pilih tujuan: ');
      readln(pilihanTujuan);

      if (pilihanTujuan >= 1) and (pilihanTujuan <= 4) then
      begin
        case pilihanTujuan of
        1: basisTujuan := 10;
        2: basisTujuan := 8;
        3: basisTujuan := 16;
        4: basisTujuan := 2;
        end;

        hasil := DariDesimal(desimal, basisTujuan);
        writeln('Hasil konversi: ', hasil);
        end
        else
        writeln('Pilihan tidak jelas!.');
        end
        else if pilihanAsal <> 0 then
        writeln('Pilihan tidak jelas!.');
        until pilihanAsal = 0;

    writeln('Doneeee!!!.');
end.



         



