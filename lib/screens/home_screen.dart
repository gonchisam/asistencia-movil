import 'package:flutter/material.dart';
import 'package:asistencia/screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Estado simulado de la geolocalización
  String _locationStatus = "Obteniendo ubicación...";
  double _distance = 999.0;
  bool _isLoadingLocation = true;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkLocation();
  }

  // Método para simular la comprobación de la ubicación
  void _checkLocation() {
    // Aquí irá la lógica para usar el paquete geolocator
    // y calcular la distancia real.
    setState(() {
      _isLoadingLocation = true;
    });

    // Simulamos una espera de 3 segundos para obtener la ubicación
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _distance = 15.5; // Distancia simulada en metros
        _locationStatus = "Estás a ${_distance.round()} metros del punto de registro.";
        _isLoadingLocation = false;
        // Habilitamos el botón solo si la distancia es menor o igual a 20 metros
        _isButtonEnabled = _distance <= 20;
      });
    });
  }

  // Método para marcar la asistencia
  void _markAttendance() {
    // Lógica para llamar a la API y registrar la asistencia
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Asistencia registrada con éxito.'),
        backgroundColor: Colors.green,
      ),
    );
    // Podríamos deshabilitar el botón después de un registro exitoso
    setState(() {
      _isButtonEnabled = false;
    });
  }

  // Método para cerrar sesión
  void _logout() {
    // Lógica para limpiar el token guardado y volver al login
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Asistencia'),
        // Usamos un color del tema principal
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 1,
        actions: [
          // Botón para cerrar sesión
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Cerrar Sesión',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Bienvenido, Usuario', // TODO: Reemplazar con el nombre real del usuario
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),

            // Tarjeta de estado de ubicación
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text(
                      'Estado de Ubicación',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 20),
                    // Muestra un indicador de carga mientras se obtiene la ubicación
                    _isLoadingLocation
                        ? const CircularProgressIndicator()
                        : Icon( // Muestra un ícono de éxito o error
                      _isButtonEnabled ? Icons.check_circle : Icons.error,
                      color: _isButtonEnabled ? Colors.green : Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      _locationStatus,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),

            // Botón para marcar asistencia
            ElevatedButton.icon(
              icon: const Icon(Icons.touch_app, size: 28),
              label: const Text('Marcar Mi Asistencia', style: TextStyle(fontSize: 18)),
              // El botón se habilita/deshabilita según la variable _isButtonEnabled
              onPressed: _isButtonEnabled ? _markAttendance : null,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                // Cambia el color si está deshabilitado
                disabledBackgroundColor: Colors.grey.shade300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}