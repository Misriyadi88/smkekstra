Create database ekstrakurikuler;

use ekstrakurikuler;

-- 1. Tabel jurusan
CREATE TABLE jurusan (
    id_jurusan INT AUTO_INCREMENT PRIMARY KEY,
    nama_jurusan VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- 2. Tabel kelas
CREATE TABLE kelas (
    id_kelas INT AUTO_INCREMENT PRIMARY KEY,
    nama_kelas VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- 3. Tabel siswa
CREATE TABLE siswa (
    id_siswa INT AUTO_INCREMENT PRIMARY KEY,
    nis VARCHAR(20) NOT NULL UNIQUE,
    nama VARCHAR(100) NOT NULL,
    id_kelas INT NOT NULL,
    id_jurusan INT NOT NULL,
    jenis_kelamin ENUM('L', 'P') NOT NULL,
    tanggal_lahir DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_siswa_kelas FOREIGN KEY (id_kelas) REFERENCES kelas(id_kelas) ON DELETE CASCADE,
    CONSTRAINT fk_siswa_jurusan FOREIGN KEY (id_jurusan) REFERENCES jurusan(id_jurusan) ON DELETE CASCADE
);

-- 4. Tabel ekstrakurikuler
CREATE TABLE ekstrakurikuler (
    id_ekskul INT AUTO_INCREMENT PRIMARY KEY,
    nama_ekskul VARCHAR(100) NOT NULL UNIQUE,
    pembina VARCHAR(100) NOT NULL,
    jadwal VARCHAR(100),
    kuota INT DEFAULT 30,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- 5. Tabel status pendaftaran
CREATE TABLE status_pendaftaran (
    id_status INT AUTO_INCREMENT PRIMARY KEY,
    nama_status VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL
);

-- 6. Tabel pendaftaran ekstrakurikuler
CREATE TABLE pendaftaran_ekskul (
    id_pendaftaran INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT NOT NULL,
    id_ekskul INT NOT NULL,
    id_status INT NOT NULL DEFAULT 2, -- default 'Menunggu'
    tanggal_daftar TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_pendaftaran_siswa FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    CONSTRAINT fk_pendaftaran_ekskul FOREIGN KEY (id_ekskul) REFERENCES ekstrakurikuler(id_ekskul) ON DELETE CASCADE,
    CONSTRAINT fk_pendaftaran_status FOREIGN KEY (id_status) REFERENCES status_pendaftaran(id_status) ON DELETE RESTRICT,
    UNIQUE (id_siswa, id_ekskul)
);

-- 7. Tabel foto kegiatan
CREATE TABLE foto_kegiatan (
    id_foto INT AUTO_INCREMENT PRIMARY KEY,
    id_ekskul INT NOT NULL,
    judul_foto VARCHAR(150),
    deskripsi TEXT,
    file_path VARCHAR(255) NOT NULL, -- simpan path/URL file foto
    tanggal_upload TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,
    
    CONSTRAINT fk_foto_ekskul FOREIGN KEY (id_ekskul) REFERENCES ekstrakurikuler(id_ekskul) ON DELETE CASCADE
);

-- 8. Tabel prestasi
CREATE TABLE prestasi (
    id_prestasi INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT NOT NULL,
    id_kelas INT NOT NULL,
    id_ekskul INT NOT NULL,
    nama_prestasi VARCHAR(150) NOT NULL, -- contoh: Juara 1 Basket Tingkat Kota
    tingkat VARCHAR(100),                -- contoh: Kota, Provinsi, Nasional
    tahun YEAR NOT NULL,
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP NULL DEFAULT NULL,

    CONSTRAINT fk_prestasi_siswa FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    CONSTRAINT fk_prestasi_kelas FOREIGN KEY (id_kelas) REFERENCES kelas(id_kelas) ON DELETE CASCADE,
    CONSTRAINT fk_prestasi_ekskul FOREIGN KEY (id_ekskul) REFERENCES ekstrakurikuler(id_ekskul) ON DELETE CASCADE
);


-- Status pendaftaran
INSERT INTO status_pendaftaran (nama_status) VALUES
('Terdaftar'),
('Menunggu'),
('Diterima'),
('Ditolak');

-- Jurusan
INSERT INTO jurusan (nama_jurusan) VALUES
('PPLG'), ('TKJ'), ('DKV'), ('Mesin'), ('MM'), ('AKT');

-- Kelas
INSERT INTO kelas (nama_kelas) VALUES
('X-1'), ('X-2'), ('X-3'),
('XI-1'), ('XI-2'), ('XI-3'),
('XII-1'), ('XII-2'), ('XII-3');


-- Siswa
INSERT INTO siswa (nis, nama, id_kelas, id_jurusan, jenis_kelamin, tanggal_lahir)
VALUES
('2025001', 'Budi Santoso', 1, 1, 'L', '2009-05-12'),
('2025002', 'Siti Aminah', 2, 2, 'P', '2009-07-21');

-- Ekskul
INSERT INTO ekstrakurikuler (nama_ekskul, pembina, jadwal, kuota) VALUES
('Basket', 'Pak Andi', 'Senin 15:00 - 17:00', 30),
('Futsal', 'Pak Budi', 'Selasa 15:00 - 17:00', 30),
('Paduan Suara', 'Bu Rina', 'Rabu 14:00 - 16:00', 40),
('Pramuka', 'Pak Joko', 'Jumat 13:00 - 16:00', 100),
('Pencak Silat', 'Pak Dedi', 'Kamis 15:00 - 17:00', 50),
('Robotik', 'Bu Ani', 'Sabtu 09:00 - 12:00', 25),
('Karya Ilmiah Remaja', 'Bu Sari', 'Senin 14:00 - 16:00', 20),
('Volly', 'Pak Hendra', 'Kamis 15:00 - 17:00', 30),
('Teater', 'Bu Maya', 'Rabu 15:00 - 17:00', 20),
('IT Club', 'Pak Arif', 'Sabtu 13:00 - 16:00', 30);


-- Pendaftaran (default status Menunggu = id_status 2)
INSERT INTO pendaftaran_ekskul (id_siswa, id_ekskul, id_status)
VALUES
(1, 1, 1), -- Budi langsung Terdaftar
(2, 2, 2); -- Siti Menunggu


SELECT p.id_pendaftaran, s.nama AS nama_siswa, k.nama_kelas, j.nama_jurusan, 
       e.nama_ekskul, sp.nama_status, p.tanggal_daftar
FROM pendaftaran_ekskul p
JOIN siswa s ON p.id_siswa = s.id_siswa
JOIN kelas k ON s.id_kelas = k.id_kelas
JOIN jurusan j ON s.id_jurusan = j.id_jurusan
JOIN ekstrakurikuler e ON p.id_ekskul = e.id_ekskul
JOIN status_pendaftaran sp ON p.id_status = sp.id_status
ORDER BY p.tanggal_daftar DESC;


-- Generate 100 siswa dummy
-- Untuk randomisasi jurusan & kelas, kita bisa pakai FLOOR(RAND()*n)+1 di MySQL. Berikut contoh query generator:

-- 100 siswa dummy
INSERT INTO siswa (nis, nama, id_kelas, id_jurusan, jenis_kelamin, tanggal_lahir)
SELECT 
    LPAD(20251000 + seq, 8, '0') AS nis,
    CONCAT('Siswa_', seq) AS nama,
    FLOOR(1 + (RAND() * 9)) AS id_kelas,       -- random 1-9 kelas
    FLOOR(1 + (RAND() * 6)) AS id_jurusan,     -- random 1-6 jurusan
    ELT(FLOOR(1 + (RAND() * 2)), 'L', 'P') AS jenis_kelamin,  -- random L/P
    DATE_ADD('2008-01-01', INTERVAL FLOOR(RAND() * 2000) DAY) AS tanggal_lahir
FROM (
    SELECT @row := @row + 1 AS seq
    FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
          UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t1,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4
          UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t2,
         (SELECT @row := 0) t0
    LIMIT 100
) AS numbers;


-- Insert ke pendaftaran ekskul (setiap siswa ambil 1 ekskul random)
INSERT INTO pendaftaran_ekskul (id_siswa, id_ekskul, id_status)
SELECT 
    s.id_siswa,
    FLOOR(1 + (RAND() * 10)) AS id_ekskul, -- random ekskul dari 1-10
    1 -- status "Terdaftar"
FROM siswa s;

-- Tambahan: 30 siswa random ikut ekskul ke-2
INSERT INTO pendaftaran_ekskul (id_siswa, id_ekskul, id_status)
SELECT 
    s.id_siswa,
    FLOOR(1 + (RAND() * 10)) AS id_ekskul,
    1
FROM siswa s
WHERE s.id_siswa IN (SELECT id_siswa FROM siswa ORDER BY RAND() LIMIT 30);



-- Foto kegiatan
INSERT INTO foto_kegiatan (id_ekskul, judul_foto, deskripsi, file_path)
VALUES
(1, 'Lomba Basket Antar Sekolah', 'Tim basket mengikuti lomba tingkat kota', '/uploads/basket_lomba1.jpg'),
(2, 'Latihan Futsal Mingguan', 'Sesi latihan rutin di lapangan futsal sekolah', '/uploads/futsal_latihan.jpg'),
(3, 'Paduan Suara Pensi', 'Penampilan di acara pensi sekolah', '/uploads/paduan_suara_pensi.jpg');

-- Prestasi siswa
INSERT INTO prestasi (id_siswa, id_kelas, id_ekskul, nama_prestasi, tingkat, tahun, keterangan)
VALUES
(5, 2, 1, 'Juara 1 Basket Tingkat Kota', 'Kota', 2024, 'Memenangkan turnamen basket pelajar se-Kota'),
(12, 3, 3, 'Juara 2 Paduan Suara Tingkat Provinsi', 'Provinsi', 2023, 'Mewakili sekolah di lomba paduan suara tingkat provinsi'),
(20, 1, 2, 'Juara Harapan 1 Futsal Tingkat Nasional', 'Nasional', 2024, 'Masuk final nasional futsal antar SMA/SMK');

