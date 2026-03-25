# Database Project - Zoljargal[Airport]

## Системийн тайлбар

Энэхүү төсөл нь [Airport] системийн өгөгдлийн санг зохион байгуулсан болно.

Систем нь дараах үндсэн хүснэгтүүдээс бүрдэнэ:

Table 1: Aircrafts
Table 2: Passengers
Table 3: Flights
Table 4: Tickets

Эдгээр хүснэгтүүд нь хоорондоо Foreign Key Холбоотой бөгөөд бодит системийн өгөгдлийг хадгалах зориулалттай.


## Ашиглах заавар (Run Instructions)

Дараах дарааллаар ажиллуулна:

1. MySQL server ажиллаж байгаа эсэхийг шалгана 
2. mysqlScript.sql файлыг нээнэ
3. Бүх кодыг нэг дор ажиллуулна

Үүний үр дүнд:

Database үүснэ
Хүснэгтүүд үүснэ
Өгөгдөл орно
Query-үүд ажиллана

## Файлын бүтэц
 /project
  |--mysqlScript.sql
  |--README.md
 SQL Script Тайлбар

mysqlScript.sql файл нь дараах хэсгүүдээс бүрдэнэ:

    -Database үүсгэх
    -Хүснэгтүүд(PK, FK)
    -Sample data (Insert)
    -Query-үүд(Join, Group by, Having)

Query бүр дээр тайлбар comment бичсэн.

## 4-р хэсэг: Онол(Security)

Strong password гэж юу вэ?
-----------------------------------
    8+ тэмдэгт орсон
    Том жижиг үсэг агуулсан
    Тоо + special тэмдэгт (!@# гэх мэт)
    Таамаглахад хэцүү
-----------------------------------


SQL injection гэж юу вэ?
-----------------------------------
    Хэрэглэгчийн input ашиглан
    SQL query-д хорт код оруулах
    Өгөгдлийн сан руу зөвшөөрөлгүй хандах attack
-----------------------------------


Өгөгдлийн сан хамгаалах 2 арга
-----------------------------------
    Input validation (оруулсан утгыг шалгах)
    backup хийх, access control, encryption
-----------------------------------

## 5-р хэсэг: Хэрэглэгч ба эрх (User & Privileges)
---
create user 'admin_user'@'localhost' identified by 'Admin123!';
Grant all privileges on airport_db.* to 'admin_user'@'localhost';

Create user 'report_user'@'localhost' identified by 'Report123!';
Grant select on airport_db.* to 'report_user'@'localhost';

show grants for 'admin_user'@'localhost';
show grants for 'report_user'@'localhost';

## 6-р хэсэг: Backup & Restore



## Оюутны Мэдээлэл
    -Нэр: Б.Золжаргал
    -Код: B222270792

GitHub Repository Link:

https://github.com/Zoloo1011/Soril-1.git