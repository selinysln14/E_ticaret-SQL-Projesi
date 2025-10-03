--Temel Sorgular
--en çok sipariþ veren 5 müþteri
SELECT TOP 5 m.ad, m.soyad, COUNT(s.id) AS siparis_sayisi
FROM Musteri m
JOIN Siparis s ON m.id = s.musteri_id
GROUP BY m.ad, m.soyad
ORDER BY siparis_sayisi DESC;


--en çok satýlan ürünler
SELECT u.ad AS urun_adi, SUM(sd.adet) AS toplam_satis
FROM Urun u
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY u.ad
ORDER BY toplam_satis DESC;

--en yüksek cirosu olan satýcýlar 
SELECT s.ad AS satici_adi, SUM(sd.adet * sd.fiyat) AS toplam_ciro
FROM Satici s
JOIN Urun u ON s.id = u.satici_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY s.ad
ORDER BY toplam_ciro DESC;

--Aggregate & Group By:
--þehirlere göre müþteri sayýsý
SELECT sehir, COUNT(*) AS musteri_sayisi
FROM Musteri
GROUP BY sehir
ORDER BY musteri_sayisi DESC;

--kategori bazlý toplam satýþlar
SELECT k.ad AS kategori_adi, SUM(sd.adet * sd.fiyat) AS toplam_satis
FROM Kategori k
JOIN Urun u ON k.id = u.kategori_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY k.ad
ORDER BY toplam_satis DESC;

--aylara göre sipariþ sayýsý
SELECT YEAR(tarih) AS yil, MONTH(tarih) AS ay, COUNT(*) AS siparis_sayisi
FROM Siparis
GROUP BY YEAR(tarih), MONTH(tarih)
ORDER BY yil, ay;

--join komutlarý
--sipariþlerde müþteri bilgisi + ürün bilgisi + satýcý bilgisi
SELECT s.id AS siparis_id, m.ad + ' ' + m.soyad AS musteri_adi, 
       u.ad AS urun_adi, sd.adet, sd.fiyat, sat.ad AS satici_adi, s.tarih
FROM Siparis s
JOIN Musteri m ON s.musteri_id = m.id
JOIN Siparis_Detay sd ON s.id = sd.siparis_id
JOIN Urun u ON sd.urun_id = u.id
JOIN Satici sat ON u.satici_id = sat.id
ORDER BY s.id;

--hiç satýlmamýþ ürünler
SELECT u.ad AS urun_adi
FROM Urun u
LEFT JOIN Siparis_Detay sd ON u.id = sd.urun_id
WHERE sd.urun_id IS NULL;

--hiç sipariþ vermemiþ müþteriler
SELECT m.ad, m.soyad
FROM Musteri m
LEFT JOIN Siparis s ON m.id = s.musteri_id
WHERE s.id IS NULL;


--Opsiyonel
--En çok kazanç saðlayan ilk 3 kategori
SELECT TOP 3 
    k.ad AS kategori_adi,
    SUM(sd.adet * sd.fiyat) AS toplam_kazanc
FROM Kategori k
JOIN Urun u ON k.id = u.kategori_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY k.ad
ORDER BY toplam_kazanc DESC;