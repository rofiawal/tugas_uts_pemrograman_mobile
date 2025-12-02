import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum StatusMahasiswa { Aktif, Cuti, Lulus }

class Hobby {
  final String nama;
  final IconData icon;
  final String deskripsi;
  final String detail;

  Hobby({
    required this.icon,
    required this.nama,
    required this.deskripsi,
    required this.detail,
  });
}

class Skill {
  final String nama;
  final double level;
  final IconData icon;
  final Color color;
  final String description;

  Skill({
    required this.nama,
    required this.level,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class Profile {
  final String nama;
  final String nim;
  final String jurusan;
  final String email;
  final String telepon;
  final StatusMahasiswa status;
  final List<Hobby> hobi;
  final List<Skill> skill;
  final String fotoPath;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.status,
    required this.hobi,
    required this.skill,
    required this.fotoPath,
  });

  String getInisial() {
    if (nama.isEmpty) return "X";
    List<String> parts = nama.split(' ');
    if (parts.length > 1) {
      return parts[0][0].toUpperCase() + parts[1][0].toUpperCase();
    } else {
      return parts[0][0].toUpperCase();
    }
  }
}

final Profile dummyProfile = Profile(
  nama: "Muhammad Rofi Awaluddin",
  nim: "23552011025",
  jurusan: "Teknik Informatika",
  email: "warlabtea123@gmail.com",
  telepon: "+62 838-9222-7274",
  status: StatusMahasiswa.Aktif,
  fotoPath: "images/foto_rofi.png",
  hobi: [
    Hobby(
      icon: FontAwesomeIcons.code,
      nama: "Coding",
      deskripsi: "Membuat aplikasi Flutter & Web di waktu luang.",
      detail:
          "Saya mulai belajar coding sejak semester 1. Saat ini sedang fokus mendalami Flutter untuk mobile development dan React untuk web. Proyek impian saya adalah membuat aplikasi manajemen keuangan pribadi.",
    ),
    Hobby(
      icon: FontAwesomeIcons.music,
      nama: "Musik",
      deskripsi: "Suka bermain gitar akustik dan cover lagu.",
      detail:
          "Musik adalah cara saya healing. Saya bisa bermain gitar dan sedikit piano. Genre favorit saya adalah Pop dan Jazz. Band favorit saya adalah Wali dan Coldplay.",
    ),
    Hobby(
      icon: FontAwesomeIcons.gamepad,
      nama: "Game",
      deskripsi: "Game favorit: Valorant & PES 2025.",
      detail:
          "Saya bermain game untuk melatih refleks dan strategi. Rank Valorant saya saat ini Ascendant. Saya juga suka game PES 2025 yang sangat menarik",
    ),
    Hobby(
      icon: FontAwesomeIcons.basketball,
      nama: "Basket",
      deskripsi: "Bermain basket 3x seminggu bersama teman.",
      detail:
          "Olahraga favorit saya sejak SMA. Saya biasanya bermain di posisi Point Guard. Basket mengajarkan saya tentang kerjasama tim dan disiplin.",
    ),
    Hobby(
      icon: FontAwesomeIcons.football,
      nama: "Football",
      deskripsi: "Bermain Sepak bola dengan teman-teman 1 minggu 3x.",
      detail:
          "Setiap akhir pekan saya menyempatkan menonton pertandingan liga Inggris. Pemain favorit saya sepanjang masa adalah Cristiano Ronaldo.",
    ),
  ],

  skill: [
    Skill(
      nama: "Flutter",
      level: 0.8,
      icon: FontAwesomeIcons.flutter,
      color: Colors.blue,
      description:
          "Framework utama yang saya gunakan untuk pengembangan aplikasi mobile lintas platform. Saya sudah membuat 3 proyek besar menggunakan Flutter, termasuk aplikasi manajemen tugas dan e-commerce sederhana.",
    ),
    Skill(
      nama: "Dart",
      level: 0.75,
      icon: FontAwesomeIcons.code,
      color: Colors.blueAccent,
      description:
          "Bahasa pemrograman di balik Flutter. Saya memahami konsep OOP, Asynchronous programming, dan Null Safety dengan baik di Dart.",
    ),
    Skill(
      nama: "Firebase",
      level: 0.6,
      icon: FontAwesomeIcons.fire,
      color: Colors.orange,
      description:
          "Backend-as-a-Service andalan saya. Berpengalaman menggunakan Firestore, Authentication, dan Cloud Storage untuk aplikasi real-time.",
    ),
    Skill(
      nama: "UI/UX",
      level: 0.5,
      icon: FontAwesomeIcons.penNib,
      color: Colors.purple,
      description:
          "Saya memiliki ketertarikan dalam desain antarmuka. Menggunakan Figma untuk wireframing dan prototyping sebelum coding.",
    ),
    Skill(
      nama: "Git",
      level: 0.85,
      icon: FontAwesomeIcons.gitAlt,
      color: Colors.deepOrange,
      description:
          "Alat version control sehari-hari. Terbiasa dengan workflow branching, merging, dan resolving conflicts di GitHub/GitLab.",
    ),
    Skill(
      nama: "Networking",
      level: 0.7,
      icon: FontAwesomeIcons.networkWired,
      color: Colors.blueGrey,
      description:
          "Memahami dasar-dasar jaringan komputer, konfigurasi router Mikrotik, dan troubleshooting koneksi LAN/WLAN.",
    ),
    Skill(
      nama: "Java",
      level: 0.6,
      icon: FontAwesomeIcons.java,
      color: Colors.red,
      description:
          "Bahasa pemrograman pertama saya. Masih sering digunakan untuk tugas kuliah backend dan pemahaman struktur data.",
    ),
    Skill(
      nama: "IT Support",
      level: 0.8,
      icon: FontAwesomeIcons.headset,
      color: Colors.teal,
      description:
          "Berpengalaman dalam instalasi software, perbaikan hardware ringan, dan membantu user memecahkan masalah teknis sehari-hari.",
    ),
  ],
);
