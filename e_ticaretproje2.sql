INSERT INTO Kategori (ad) VALUES 
('Elektronik'), 
('Kitap'), 
('Moda');

INSERT INTO Satici (ad, adres) VALUES
('TeknoMarket', 'Ýstanbul'),
('KitapYurdu', 'Ankara'),
('ModaEv', 'Ýzmir');

INSERT INTO Musteri (ad, soyad, email, sehir) VALUES
('Ali', 'Yýlmaz', 'ali@example.com', 'Ýstanbul'),
('Ayþe', 'Demir', 'ayse@example.com', 'Ankara'),
('Mehmet', 'Kaya', 'mehmet@example.com', 'Ýzmir');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Laptop', 25000, 10, 1, 1), 
('Kulaklýk', 1500, 50, 1, 1), 
('Roman Kitabý', 120, 100, 2, 2), 
('Tiþört', 200, 80, 3, 3);

INSERT INTO Siparis (musteri_id, toplam_tutar, odeme_turu) VALUES
(1, 26500, 'Kredi Kartý'),
(2, 120, 'Havale');

INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 25000),   -- Ali Laptop aldý
(1, 2, 1, 1500),    -- Ali Kulaklýk aldý
(2, 3, 1, 120);     -- Ayþe Roman aldý

--Update
UPDATE Urun
SET fiyat = 220
WHERE ad = 'Tiþört';

--Delete
DELETE FROM Musteri
WHERE email = 'mehmet@example.com';

--Truncate
TRUNCATE TABLE Siparis_Detay;