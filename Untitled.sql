CREATE TABLE `produk` (
  `id_produk` int PRIMARY KEY AUTO_INCREMENT,
  `nama_produk` varchar(50),
  `harga_produk` decimal(10,0),
  `jumlah_stok` int,
  `identitas_produk` text
);

CREATE TABLE `karyawan` (
  `id_karyawan` int PRIMARY KEY AUTO_INCREMENT,
  `nama_karyawan` varchar(50),
  `jabatan` enum(admin,staff,maintainer)
);

CREATE TABLE `ringkas_pesanan` (
  `id_ringkas` int PRIMARY KEY AUTO_INCREMENT,
  `nama_customer` varchar(50),
  `alamat_customer` varchar(255),
  `metode_pembayaran` enum(tunai,transfer,qris),
  `waktu_pesan` timestamp,
  `nama_karyawan` varchar(50),
  `catatan` text,
  `id_karyawan` int,
  `total_harga` decimal(10,0),
  `gmail_customer` varchar(50),
  `ditangani` enum(selesai,proses,belum)
);

CREATE TABLE `detail_pesanan` (
  `id_detail` int PRIMARY KEY AUTO_INCREMENT,
  `id_produk` int,
  `id_ringkas` int,
  `jumlah_beli` int,
  `total_harga` decimal(10,0),
  `harga_satuan` decimal(10,0)
);

CREATE TABLE `laporan_bulanan` (
  `id_laporan` int PRIMARY KEY AUTO_INCREMENT,
  `tahun_bulan` varchar(50),
  `total_pemasukan` decimal(10,0),
  `jumlah_transaksi` int
);

CREATE TABLE `laporan_mingguan` (
  `id_laporan` int PRIMARY KEY AUTO_INCREMENT,
  `tahun_minggu` varchar(10),
  `total_pemasukan` decimal(10,0),
  `jumlah_transaksi` int
);

CREATE TABLE `laporan_harian` (
  `id_laporan` int PRIMARY KEY AUTO_INCREMENT,
  `tanggal` date,
  `total_pemasukan` decimal(10,0),
  `jumlah_transaksi` int,
  `jam_teramai` int,
  `jumlah_teramai` int
);

CREATE TABLE `login` (
  `id_login` int PRIMARY KEY AUTO_INCREMENT,
  `nama_login` varchar(50),
  `kedudukan` enum(user,admin,manager,staff,maintainer),
  `membership` enum(silver,gold),
  `password` varchar(255),
  `absensi` enum(hadir,tidak hadir),
  `waktu_absensi` timestamp,
  `staff_kerja` enum(masakan,minuman,pelayan),
  `gmail` varchar(50)
);

ALTER TABLE `detail_pesanan` ADD FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`);

ALTER TABLE `detail_pesanan` ADD FOREIGN KEY (`id_ringkas`) REFERENCES `ringkas_pesanan` (`id_ringkas`) ON DELETE CASCADE;

ALTER TABLE `ringkas_pesanan` ADD FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id_karyawan`);
