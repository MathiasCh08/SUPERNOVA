import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:supernova_app/supernova_models.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supernova',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark().copyWith(
          primary: const Color(0xFFE5A93C), 
          secondary: const Color(0xFF6A1B9A), 
        ),
      ),
      home: const PantallaBienvenida(),
    );
  }
}

// 1. PANTALLA DE BIENVENIDA GENERAL
class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.all(28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0xFFFFF7C2), Color(0xFFE5A93C), Color(0xFF6A1B9A), Colors.transparent],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "SUPERNOVA",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4),
              ),
              const Text(
                "SISTEMA DIGITAL DE TRANSPORTE",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, letterSpacing: 2, color: Color(0xFFE5A93C)),
              ),
              const SizedBox(height: 60),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5A93C),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PantallaRegistroUnificada()));
                },
                child: const Text("Registrarse en el Sistema", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. PANTALLA DE REGISTRO UNIFICADA (SELECCIÓN DE ROL)
class PantallaRegistroUnificada extends StatelessWidget {
  const PantallaRegistroUnificada({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Crear Cuenta",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Selecciona tu perfil para ingresar a Supernova",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 40),
              
              _tarjetaRol(
                context: context,
                icono: Icons.directions_bus_rounded,
                titulo: "Pasajero / Usuario",
                descripcion: "Viaja, rastrea rutas en tiempo real y gestiona pagos digitales.",
                colorBorde: const Color(0xFF333333),
                destino: const RegistroPasajero(tipoUsuario: "Usuario Regular"),
              ),
              const SizedBox(height: 16),
              
              _tarjetaRol(
                context: context,
                icono: Icons.school_rounded,
                titulo: "Estudiante",
                descripcion: "Accede a tarifas especiales vinculando tu código institucional.",
                colorBorde: const Color(0xFF6A1B9A), 
                destino: const RegistroEstudiante(),
              ),
              const SizedBox(height: 16),
              
              _tarjetaRol(
                context: context,
                icono: Icons.badge_rounded,
                titulo: "Chofer de Unidad",
                descripcion: "Accede al panel de control operativo mediante token único empresarial.",
                colorBorde: const Color(0xFFE5A93C), 
                destino: const RegistroChofer(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tarjetaRol({
    required BuildContext context,
    required IconData icono,
    required String titulo,
    required String descripcion,
    required Color colorBorde,
    required Widget destino,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => destino));
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorBorde, width: 1.5),
        ),
        child: Row(
          children: [
            Icon(icono, size: 32, color: colorBorde),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titulo, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(descripcion, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// 3. REGISTRO ESPECÍFICO PARA ESTUDIANTES (CON CÓDIGO MAESTRO EXCLUSIVO)
class RegistroEstudiante extends StatefulWidget {
  const RegistroEstudiante({super.key});

  @override
  State<RegistroEstudiante> createState() => _RegistroEstudianteState();
}

class _RegistroEstudianteState extends State<RegistroEstudiante> {
  final TextEditingController _codigoController = TextEditingController();
  bool _codigoValidado = false;
  String? errorTexto;

  void _validarCodigoInstitucional() {
    String codigoIngresado = _codigoController.text.toUpperCase().trim();

    // 1. TU ACCESO ÚNICO MAESTRO (BYPASS DIRECTO AL MAPA)
    if (codigoIngresado == "M4THIAS-DEV") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚡ Modo Desarrollador: Acceso concedido sin autenticación.")),
      );
      Navigator.pushAndRemoveUntil(
        context, 
        MaterialPageRoute(builder: (context) => const PantallaPrincipalApp()), 
        (route) => false,
      );
      return;
    }

    // 2. CÓDIGO PARA ESTUDIANTES REGULARES (LOS OBLIGA A PASAR POR EL LOGUEO POSTERIOR)
    if (codigoIngresado == "EST-2026" || codigoIngresado == "SUPER-STUDENT") {
      setState(() {
        _codigoValidado = true;
        errorTexto = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✓ Convenio institucional verificado con éxito.")),
      );
    } else {
      setState(() {
        _codigoValidado = false;
        errorTexto = "Código no registrado en el padrón estudiantil.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.school_rounded, size: 48, color: Color(0xFF6A1B9A)),
              const SizedBox(height: 16),
              const Text("Perfil Estudiante", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text(
                "Ingresa el código entregado por tu institución para activar tu beneficio tarifario.", 
                textAlign: TextAlign.center, 
                style: TextStyle(color: Colors.grey, fontSize: 13)
              ),
              const SizedBox(height: 28),
              
              TextField(
                controller: _codigoController,
                enabled: !_codigoValidado,
                decoration: InputDecoration(
                  labelText: "Código Estudiantil / Institucional",
                  errorText: errorTexto,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.verified_user_rounded),
                  suffixIcon: _codigoValidado ? const Icon(Icons.check_circle, color: Colors.greenAccent) : null,
                ),
              ),
              const SizedBox(height: 16),
              
              if (!_codigoValidado) ...[
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A1B9A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _validarCodigoInstitucional,
                  child: const Text("Validar Código", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ] else ...[
                const Text(
                  "Ahora, vincula tu cuenta de acceso rápido:",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                _botonRedSocial(Icons.g_mobiledata_rounded, "Continuar con Google", const Color(0xFF1F1F1F), () {
                  _finalizarRegistro(context);
                }),
                const SizedBox(height: 12),
                _botonRedSocial(Icons.apple_rounded, "Continuar con Apple ID", const Color(0xFF1F1F1F), () {
                  _finalizarRegistro(context);
                }),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _botonRedSocial(IconData icono, String texto, Color fondo, VoidCallback accion) {
    return InkWell(
      onTap: accion,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(color: fondo, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(icono, size: 24),
            const SizedBox(width: 16),
            Text(texto, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  void _finalizarRegistro(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registro exitoso como Estudiante")),
    );
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const PantallaPrincipalApp()), (route) => false);
  }
}

// 4. FLUJO DE LOGUEO PARA PASAJEROS REGULARES
class RegistroPasajero extends StatelessWidget {
  final String tipoUsuario;
  const RegistroPasajero({super.key, required this.tipoUsuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text("Registro: $tipoUsuario", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text("Autentícate de forma rápida y segura.", style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 32),
              
              _botonRedSocial(Icons.g_mobiledata_rounded, "Continuar con Google", const Color(0xFF1F1F1F), () {
                _irAlMapa(context);
              }),
              const SizedBox(height: 12),
              
              _botonRedSocial(Icons.apple_rounded, "Continuar con Apple ID", const Color(0xFF1F1F1F), () {
                _irAlMapa(context);
              }),
              const SizedBox(height: 12),
              
              _botonRedSocial(Icons.phone_android_rounded, "Verificar por Teléfono (SMS)", const Color(0xFF6A1B9A), () {
                _irAlMapa(context);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botonRedSocial(IconData icono, String texto, Color fondo, VoidCallback accion) {
    return InkWell(
      onTap: accion,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(color: fondo, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(icono, size: 24),
            const SizedBox(width: 16),
            Text(texto, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  void _irAlMapa(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Registro exitoso como $tipoUsuario")),
    );
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const PantallaPrincipalApp()), (route) => false);
  }
}

// 5. PANTALLA PRINCIPAL DE LA APLICACIÓN (CON MENÚ DE OPCIONES ABAJO)
class PantallaPrincipalApp extends StatefulWidget {
  const PantallaPrincipalApp({super.key});

  @override
  State<PantallaPrincipalApp> createState() => _PantallaPrincipalAppState();
}

class _PantallaPrincipalAppState extends State<PantallaPrincipalApp> {
  int _indiceSeleccionado = 0;

  final List<Widget> _pantallas = [
    const VistaMapaRastreo(),
    const Center(child: Text("💳 Módulo de Pagos Digitales (Próximamente)", style: TextStyle(color: Colors.grey, fontSize: 16))),
    const Center(child: Text("⚙️ Configuración del Perfil (Próximamente)", style: TextStyle(color: Colors.grey, fontSize: 16))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _indiceSeleccionado,
        children: _pantallas,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceSeleccionado,
        onTap: (index) {
          setState(() {
            _indiceSeleccionado = index;
          });
        },
        backgroundColor: const Color(0xFF0A0A0A),
        selectedItemColor: const Color(0xFFE5A93C),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map_rounded),
            label: 'Rastreo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Pagos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

// 6. VISTA INTERACTIVA DEL MAPA GEOLOCALIZADO
class VistaMapaRastreo extends StatefulWidget {
  const VistaMapaRastreo({super.key});

  @override
  State<VistaMapaRastreo> createState() => _VistaMapaRastreoState();
}

class _VistaMapaRastreoState extends State<VistaMapaRastreo> {
  final SistemaSupernova sistema = SistemaSupernova();
  Autobus? busRuta;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    Ruta rutaPital = Ruta("R1", "Ciudad Quesada - Pital", "15:00");
    busRuta = Autobus(
      idUnidad: "SUPERNOVA-01",
      placa: "BUS-2026",
      rutaAsignada: rutaPital,
      capacidadMaxima: 45,
      aforoActual: 24,
      latitud: 10.3238,
      longitud: -84.4271,
    );

    sistema.listaBuses.add(busRuta!);
    
    sistema.encenderGpsSimulado("SUPERNOVA-01", () {
      if (mounted) {
        setState(() {});
        _mapController?.animateCamera(
          CameraUpdate.newLatLng(LatLng(busRuta!.latitud, busRuta!.longitud)),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    LatLng posicionActualBus = LatLng(busRuta!.latitud, busRuta!.longitud);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rastreo en Tiempo Real", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            onPressed: () {
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const PantallaBienvenida()), (route) => false);
            },
          )
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: posicionActualBus,
              zoom: 15.0,
            ),
            onMapCreated: (controller) => _mapController = controller,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            markers: {
              Marker(
                markerId: const MarkerId("bus_live_marker"),
                position: posicionActualBus,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
                infoWindow: InfoWindow(
                  title: busRuta!.rutaAsignada.nombreRuta,
                  snippet: "Espacios: ${busRuta!.aforoActual}/${busRuta!.capacidadMaxima}",
                ),
              ),
            },
          ),
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0A0A).withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF6A1B9A), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.flash_on, color: Color(0xFFE5A93C), size: 20),
                      const SizedBox(width: 8),
                      Text(
                        busRuta!.rutaAsignada.nombreRuta,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Próxima salida: ${busRuta!.rutaAsignada.proximaSalida}",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const Divider(height: 20, color: Color(0xFF222222)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Capacidad de la Unidad", style: TextStyle(color: Colors.grey, fontSize: 11)),
                          const SizedBox(height: 2),
                          Text(
                            "${busRuta!.aforoActual} / ${busRuta!.capacidadMaxima} Asientos ocupados",
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6A1B9A).withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "GPS VIVO",
                          style: TextStyle(color: Color(0xFFFFF7C2), fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 7. REGISTRO SEGURO DE CHOFERES
class RegistroChofer extends StatefulWidget {
  const RegistroChofer({super.key});

  @override
  State<RegistroChofer> createState() => _RegistroChoferState();
}

class _RegistroChoferState extends State<RegistroChofer> {
  final TextEditingController _tokenController = TextEditingController();
  String? errorTexto;

  void _validarToken() {
    if (_tokenController.text == "CH-PIT-2026") {
      Navigator.pushAndRemoveUntil(
        context, 
        MaterialPageRoute(builder: (context) => const PanelChoferApp()),
        (route) => false
      );
    } else {
      setState(() {
        errorTexto = "Token de unidad inválido. Acceso denegado.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.lock_person_rounded, size: 48, color: Color(0xFFE5A93C)),
              const SizedBox(height: 16),
              const Text("Acceso Chofer", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text(
                "Se requiere el token único asignado por la empresa de transportes.", 
                textAlign: TextAlign.center, 
                style: TextStyle(color: Colors.grey, fontSize: 13)
              ),
              const SizedBox(height: 28),
              
              TextField(
                controller: _tokenController,
                decoration: InputDecoration(
                  labelText: "Token Corporativo",
                  errorText: errorTexto,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.key_rounded),
                ),
              ),
              const SizedBox(height: 20),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE5A93C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _validarToken,
                child: const Text("Verificar Token", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 8. PANEL OPERATIVO DE MONITOREO (CHOFER)
class PanelChoferApp extends StatefulWidget {
  const PanelChoferApp({super.key});

  @override
  State<PanelChoferApp> createState() => _PanelChoferAppState();
}

class _PanelChoferAppState extends State<PanelChoferApp> {
  final SistemaSupernova sistema = SistemaSupernova();
  Autobus? busSeleccionado;

  @override
  void initState() {
    super.initState();
    Ruta rutaPital = Ruta("R1", "Ciudad Quesada - Pital", "15:00");
    
    Autobus bus2 = Autobus(
      idUnidad: "BUS-CERCANO",
      placa: "BBB-222",
      rutaAsignada: rutaPital, 
      capacidadMaxima: 45,
      aforoActual: 40, 
      latitud: 10.3250,
      longitud: -84.4280,
    );

    sistema.listaBuses.add(bus2);
    busSeleccionado = sistema.buscarBusCercano(10.3238, -84.4271, "R1");

    if (busSeleccionado != null) {
      sistema.encenderGpsSimulado("BUS-CERCANO", () {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500), 
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0xFFFFF7C2), Color(0xFFE5A93C), Color(0xFF6A1B9A), Colors.transparent],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              if (busSeleccionado != null) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161616), 
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF222222)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        busSeleccionado!.rutaAsignada.nombreRuta,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Salida: ${busSeleccionado!.rutaAsignada.proximaSalida}",
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                      const Divider(height: 24, color: Color(0xFF333333)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                        children: [
                          Text("Unidad: ${busSeleccionado!.idUnidad}", style: const TextStyle(fontSize: 13)),
                          Text("Placa: ${busSeleccionado!.placa}", style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Pasajeros a bordo:", style: TextStyle(fontSize: 15)),
                          Text(
                            "${busSeleccionado!.aforoActual} / ${busSeleccionado!.capacidadMaxima}",
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Coordenadas GPS: (${busSeleccionado!.latitud.toStringAsFixed(5)}, ${busSeleccionado!.longitud.toStringAsFixed(5)})",
                        style: const TextStyle(fontSize: 11, color: Colors.grey, fontFamily: 'monospace'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: busSeleccionado!.aforoActual >= busSeleccionado!.capacidadMaxima
                        ? const Color(0xFF2C1313) 
                        : const Color(0xFF132C18), 
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        busSeleccionado!.aforoActual >= busSeleccionado!.capacidadMaxima
                            ? Icons.warning_amber_rounded
                            : Icons.check_circle_outline_rounded,
                        color: busSeleccionado!.aforoActual >= busSeleccionado!.capacidadMaxima
                            ? Colors.redAccent
                            : Colors.greenAccent,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          busSeleccionado!.aforoActual >= busSeleccionado!.capacidadMaxima
                              ? "Capacidad máxima alcanzada. Bus lleno."
                              : "Espacio disponible en la unidad.",
                          style: TextStyle(
                            color: busSeleccionado!.aforoActual >= busSeleccionado!.capacidadMaxima
                                ? Colors.redAccent
                                : Colors.greenAccent,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            busSeleccionado!.cambiarAforo(busSeleccionado!.aforoActual - 1);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4A148C), 
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF6A1B9A)),
                          ),
                          child: const Text(
                            "Pasajero -",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            busSeleccionado!.cambiarAforo(busSeleccionado!.aforoActual + 1);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFC59131), Color(0xFFE5A93C)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Pasajero +",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}