CREATE TABLE `events` (
    `id_event` int(11) NOT NULL AUTO_INCREMENT,
    `id_kategori` int(11) DEFAULT NULL,
    `nama_event` varchar(100) NOT NULL,
    `tema_event` varchar(100) NOT NULL,
    `alamat_event` varchar(100) NOT NULL,
    `deskripsi_event` text DEFAULT NULL,
    `harga_event` decimal(10, 2) NOT NULL,
    `status_event` enum(
        'accepted',
        'rejected',
        'pending'
    ) DEFAULT 'pending',
    `id_user` int(11) DEFAULT NULL,
    PRIMARY KEY (`id_event`),
    KEY `id_user` (`id_user`),
    KEY `id_kategori` (`id_kategori`),
    CONSTRAINT `events_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`),
    CONSTRAINT `events_ibfk_2` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

CREATE TABLE `daftar_eo` (
    `id_eo` int(11) NOT NULL AUTO_INCREMENT,
    `nama_eo` varchar(50) DEFAULT NULL,
    `nama_ceo` varchar(50) DEFAULT NULL,
    `wa_ceo` int(20) DEFAULT NULL,
    `harga_paket` double(10, 2) DEFAULT NULL,
    PRIMARY KEY (`id_eo`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

CREATE TABLE `daftar_eo` (
    `id_eo` int(11) NOT NULL AUTO_INCREMENT,
    `nama_eo` varchar(50) DEFAULT NULL,
    `nama_ceo` varchar(50) DEFAULT NULL,
    `wa_ceo` int(20) DEFAULT NULL,
    `harga_paket` double(10, 2) DEFAULT NULL,
    PRIMARY KEY (`id_eo`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

Name
Comment
CREATE TABLE `order_event` (
    `id_event` int(11) NOT NULL AUTO_INCREMENT,
    `nama_event` varchar(50) DEFAULT NULL,
    `lokasi_event` varchar(50) DEFAULT NULL,
    `tanggal_event` date DEFAULT NULL,
    `paket` varchar(50) DEFAULT NULL,
    `deskripsi` varchar(70) DEFAULT NULL,
    PRIMARY KEY (`id_event`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

CREATE TABLE `roles` (
    `id_role` int(11) NOT NULL AUTO_INCREMENT,
    `nama_role` varchar(50) NOT NULL,
    PRIMARY KEY (`id_role`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

CREATE TABLE `users` (
    `id_user` int(11) NOT NULL AUTO_INCREMENT,
    `nama_depan` varchar(50) NOT NULL,
    `nama_belakang` varchar(50) NOT NULL,
    `alamat_email` varchar(100) NOT NULL,
    `kata_sandi` varchar(255) NOT NULL,
    `id_role` int(11) NOT NULL,
    PRIMARY KEY (`id_user`),
    UNIQUE KEY `alamat_email` (`alamat_email`),
    KEY `id_role` (`id_role`),
    CONSTRAINT `users_ibfk_1` FOREIGN KEY (`id_role`) REFERENCES `roles` (`id_role`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 9 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;
