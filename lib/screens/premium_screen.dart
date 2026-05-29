import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../theme/app_theme.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  final _emailController = TextEditingController();
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _emailController.text = Provider.of<UserProvider>(context, listen: false).email;
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handlePayment() async {
    if (_emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Por favor ingresa tu correo')));
      return;
    }

    setState(() => _isProcessing = true);
    
    // Simular procesamiento
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      await Provider.of<UserProvider>(context, listen: false).activatePremium(_emailController.text);
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppTheme.surfaceColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: const Text('¡Pago Exitoso!', style: TextStyle(color: AppTheme.primaryColor)),
          content: const Text('Gracias por adquirir Aura Premium. En unos momentos te notificamos.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Cerrar dialogo
                Navigator.pop(context); // Regresar de la pantalla premium
              },
              child: const Text('Entendido', style: TextStyle(color: AppTheme.primaryColor)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppTheme.backgroundColor,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Aura Premium', style: TextStyle(fontWeight: FontWeight.bold)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryColor, Colors.deepPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.star_rounded, size: 80, color: Colors.white),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Disfruta de la mejor experiencia musical sin límites.',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 30),
                  _buildFeature(Icons.notifications_active_rounded, 'Notificaciones para el audio', 'Recibe alertas personalizadas de tu música (Próximamente).'),
                  _buildFeature(Icons.cloud_off_rounded, 'Modo Offline', 'Descarga tus canciones favoritas para escucharlas sin internet (Próximamente).'),
                  _buildFeature(Icons.support_agent_rounded, 'Asistencia premium', 'Soporte prioritario 24/7 para clientes premium.'),
                  _buildFeature(Icons.high_quality_rounded, 'Audio Premium', 'Accede a la más alta fidelidad de sonido disponible.'),
                  _buildFeature(Icons.play_circle_fill_rounded, 'Reproducción Ilimitada', 'Funciones de reproducción avanzadas exclusivas.'),
                  
                  const SizedBox(height: 40),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.cardColor,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Pago Único y Permanente',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          '\$9.99 USD',
                          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            hintText: 'Tu correo electrónico',
                            prefixIcon: const Icon(Icons.email_outlined),
                            filled: true,
                            fillColor: Colors.black26,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            onPressed: _isProcessing ? null : _handlePayment,
                            child: _isProcessing 
                              ? const CircularProgressIndicator(color: Colors.black)
                              : const Text('Pagar Ahora', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
