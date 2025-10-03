#  E-Ticaret SQL Projesi

## Amaç
SQL yaz kampı boyunca öğrendiklerimi uygulamaya sokan bu projede gerçek bir e-ticaret platformunu modellemek için SQL Server üzerinde tablo tasarımı, veri ekleme/güncelleme, raporlama sorguları yaptım. Benim tasarladığım e-ticaret platformu günlük olarak kullandığımız e-ticaret platformlarının çok daha basit bir versiyonu.

##  İçerik
1. **ER_Diagram.png** → Tablolar ve ilişkiler
2. **e_ticaretproje.sql** → Veritabanı tasarımı
3. **e_ticaretproje2.sql** → Veri ekleme ve güncelleme
4. **e_ticaretproje-sorgusu.sql** → Veri sorgulama ve raporlama
5. **README.md** → Dokümantasyon 

##  Tasarım
- Musteri, Urun, Kategori, Satici, Siparis tablolarını ilk derste öğrendiğimiz kodlarla oluşturdum.
- İlişkileri foreign key’ler ile tanımladım.
- Sipariş–Ürün ilişkisi çoktan çoğa olduğundan `Siparis_Detay` köprü tablosunu kullandım.

##  Karşılaşılan Zorluklar
- Stok güncellemeleri için ekstra sorgular yazmak gerekti.
- Çoktan çoğa ilişkiler için aracı bir tablo (`Siparis_Detay`) kurdum. Bu tablonun kurulumu ve işleyişi için ai dan yardım aldım.
- Manuel update etmek zorunda kaldım biraz araştırınca trigger diye bir çözümün oluduğunu öğrendim ama manuel update kullandım.