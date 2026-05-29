import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../theme/app_theme.dart';
import '../providers/user_provider.dart';
import 'profile_screen.dart';
import 'equalizer_screen.dart';
import 'premium_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuraciones'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<UserProvider>(
        builder: (context, user, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildPremiumBanner(context, user.isPremium),
              const SizedBox(height: 20),
              
              _buildSectionHeader('Cuenta'),
              _buildListTile(
                Icons.person_outline_rounded, 
                'Perfil del usuario', 
                '${user.name} • ${user.email}',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
              ),
              const SizedBox(height: 20),
              
              _buildSectionHeader('Reproducción'),
              _buildSwitchTile(
                Icons.high_quality_rounded, 
                'Audio de alta calidad', 
                user.isPremium, 
                enabled: user.isPremium,
                subtitle: user.isPremium ? 'Activado' : 'Solo para Premium',
              ),
              _buildListTile(
                Icons.equalizer_rounded, 
                'Ecualizador', 
                'Personaliza tu sonido',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EqualizerScreen())),
              ),
              const SizedBox(height: 20),
              
              _buildSectionHeader('Almacenamiento'),
              _buildListTile(
                Icons.delete_outline_rounded, 
                'Borrar caché', 
                'Libera espacio en tu dispositivo',
                onTap: () => _showClearCacheDialog(context),
              ),
              const SizedBox(height: 20),
              
              _buildSectionHeader('Acerca de'),
              _buildListTile(Icons.info_outline_rounded, 'Versión de AuraMusic', '1.0.0 (Prueba)', onTap: null),
              _buildListTile(Icons.description_outlined, 'Términos y condiciones', 'Legales', onTap: null),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPremiumBanner(BuildContext context, bool isPremium) {
    if (isPremium) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [AppTheme.primaryColor, Colors.deepPurple]),
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Row(
          children: [
            Icon(Icons.stars_rounded, color: Colors.white, size: 40),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Aura Premium Activo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('Gracias por tu apoyo permanente', style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumScreen())),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Row(
          children: [
            Icon(Icons.star_rounded, color: Colors.black, size: 40),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Obtener Aura Premium', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('Audio premium, asistencia y más', style: TextStyle(color: Colors.black54, fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: Colors.black),
          ],
        ),
      ),
    );
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Borrar caché'),
        content: const Text('¿Estás seguro de que deseas liberar el espacio de la caché? No se borrarán tus canciones descargadas ni tus playlists.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar', style: TextStyle(color: Colors.grey))),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _clearCache();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Caché borrada exitosamente')));
              }
            },
            child: const Text('Confirmar', style: TextStyle(color: AppTheme.primaryColor)),
          ),
        ],
      ),
    );
  }

  Future<void> _clearCache() async {
    try {
      final cacheDir = await getTemporaryDirectory();
      if (cacheDir.existsSync()) {
        cacheDir.deleteSync(recursive: true);
      }
    } catch (e) {
      debugPrint('Error clearing cache: $e');
    }
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: subtitle.isNotEmpty ? Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)) : null,
        trailing: onTap != null ? const Icon(Icons.chevron_right_rounded, color: Colors.grey) : null,
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile(IconData icon, String title, bool value, {bool enabled = true, String? subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SwitchListTile(
        secondary: Icon(icon, color: enabled ? Colors.white : Colors.grey),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: enabled ? Colors.white : Colors.grey)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)) : null,
        activeTrackColor: AppTheme.primaryColor,
        value: value,
        onChanged: enabled ? (val) {} : null,
      ),
    );
  }
}
