// lib/screens/home_screen.dart
// Langkah 5: Halaman Profil yang Reaktif
// - Kategorisasi Data: Biodata, Alamat, Pekerjaan
// - Pelindung Null Safety (?? '-')
// - Fungsi Logout: bersihkan Singleton & kembali ke Login

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/user_session.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil data dari Singleton Session (Global Memory)
    final session = UserSession();
    final authService = AuthService();

    void handleLogout() {
      // Tampilkan dialog konfirmasi
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF1a1a2e),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Konfirmasi Logout',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'Apakah Anda yakin ingin keluar?',
            style: GoogleFonts.poppins(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Batal',
                style: GoogleFonts.poppins(color: Colors.white54),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Logout: bersihkan semua Singleton memory
                authService.logout();

                // Kembali ke Login Screen (hapus semua route sebelumnya)
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Logout',
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0f0f1a),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1a1a2e),
        elevation: 0,
        title: Text(
          'Profil Saya',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        // Tombol Logout
        actions: [
          TextButton.icon(
            onPressed: handleLogout,
            icon: const Icon(Icons.logout, color: Colors.redAccent, size: 18),
            label: Text(
              'Logout',
              style: GoogleFonts.poppins(
                color: Colors.redAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header: Avatar + Nama
            _buildProfileHeader(session),

            const SizedBox(height: 20),

            // Biodata
            _buildCard(
              title: 'Biodata',
              icon: Icons.person_outline,
              children: [
                _buildInfoRow('Nama Lengkap', session.fullName.isEmpty ? '-' : session.fullName),
                _buildInfoRow('Username', session.username ?? '-'),
                _buildInfoRow('Email', session.email ?? '-'),
                _buildInfoRow('Gender', session.gender ?? '-'),
                _buildInfoRow('ID', session.id?.toString() ?? '-'),
              ],
            ),

            const SizedBox(height: 12),

            // Kontak
            _buildCard(
              title: 'Kontak',
              icon: Icons.contact_phone_outlined,
              children: [
                _buildInfoRow('Telepon', session.phone ?? '-'),
                _buildInfoRow('Tanggal Lahir', session.birthDate ?? '-'),
              ],
            ),

            const SizedBox(height: 12),

            // Alamat
            _buildCard(
              title: 'Alamat',
              icon: Icons.location_on_outlined,
              children: [
                _buildInfoRow('Jalan', session.address ?? '-'),
                _buildInfoRow('Kota', session.city ?? '-'),
              ],
            ),

            const SizedBox(height: 12),

            // Pekerjaan
            _buildCard(
              title: 'Pekerjaan',
              icon: Icons.work_outline,
              children: [
                _buildInfoRow('Perusahaan', session.company ?? '-'),
                _buildInfoRow('Jabatan', session.role ?? '-'),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Widget Header Profile
  Widget _buildProfileHeader(UserSession session) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1a1a2e), Color(0xFF533483)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Avatar dari image URL / fallback
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white24,
            backgroundImage: session.image != null
                ? NetworkImage(session.image!)
                : null,
            // Null Safety: tampilkan icon jika tidak ada gambar
            child: session.image == null
                ? const Icon(Icons.person, color: Colors.white, size: 36)
                : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // Null Safety: operator ?? '-'
                  session.fullName.isEmpty ? '-' : session.fullName,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '@${session.username ?? '-'}',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    session.role ?? 'User',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget Card Info
  Widget _buildCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Row(
            children: [
              Icon(icon, color: const Color(0xFF533483), size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white12, height: 20),
          ...children,
        ],
      ),
    );
  }

  // Widget baris info (label + value)
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white38,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              // Null Safety: nilai sudah diproteksi sebelum masuk sini
              value,
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
