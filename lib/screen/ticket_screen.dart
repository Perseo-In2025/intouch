import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intouch/screen/home_screen.dart';
import 'package:intouch/util/colors.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {

  //funcion para volver a inicio
  void _returnHome(){
    Navigator.push(context, 
      MaterialPageRoute(builder: (context) => HomeScreen())
    );
  }


  @override
  Widget build(BuildContext context) {
    // Declaramos las medidas
    final size = MediaQuery.of(context).size;
    final isLandscape = size.width > size.height;
    final isTablet = size.shortestSide >= 600;

    return Scaffold(
      backgroundColor: IColors.backgroundLight,
      body: Center(
        child: Stack(
          children: [
            // Elementos decorativos de fondo
            _buildBackgroundShapes(size),
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 40.0 : 20.0,
                    vertical: isTablet ? 30.0 : 20.0,
                  ),
                  child: Column(
                    children: [
                      // Logo y título
                      _buildHeader(isTablet, isLandscape),
                      SizedBox(height: isLandscape ? 40 : 60),
                      // Contenido principal
                      _buildMainContent(isTablet, isLandscape),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      )
    );
  }

  // Decoraciones
  Widget _buildBackgroundShapes(Size size) {
    return Stack(
      children: [
        // Forma decorativa superior izquierda
        Positioned(
          top: -50,
          left: -30,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: IColors.primaryTeal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(60),
            ),
          ),
        ),

        // Forma decorativa superior derecha
        Positioned(
          top: 50,
          right: -40,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: IColors.accentTeal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(40),
            ),
          ),
        ),

        // Forma decorativa inferior izquierda
        Positioned(
          bottom: 100,
          left: -20,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: IColors.lightTeal.withOpacity(0.25),
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),

        // Forma decorativa inferior derecha
        Positioned(
          bottom: -30,
          right: 20,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: IColors.darkTeal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
            ),
          ),
        ),

        // Formas adicionales para más dinamismo
        Positioned(
          top: size.height * 0.3,
          left: 20,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: IColors.primaryTeal.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),

        Positioned(
          bottom: size.height * 0.4,
          right: 40,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: IColors.accentTeal.withOpacity(0.18),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(bool isTablet, bool isLandscape) {
    return Center(
      child: Image.asset(
        "assets/logo_insalud.png",
        height: isTablet ? 40 : 20,
        fit: BoxFit.contain,
      ),
    );
  }

  // Widget Contenido principal
  Widget _buildMainContent(bool isTablet, bool isLandscape) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: isTablet ? 600 : double.infinity,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.asset(
            "assets/check.png",
            height: isTablet ? 100 : 60,
            fit: BoxFit.contain,
          ),
          SizedBox(height: isTablet ? 20 : 16),
          // Título principal
          Text(
            '¡Ticket Generado!',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: isTablet ? 50 : 40,
              fontWeight: FontWeight.w800,
              color: IColors.darkBlue,
              height: 1.3,
            ),
          ),
          SizedBox(height: isTablet ? 15 : 5),
          // Subtítulo
          Text(
            'Su turno ha sido registrado exitosamente',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: isTablet ? 30 : 20,
              color: IColors.softGray,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: isLandscape ? 25 : 15),

          // Tarjeta principal
          Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: isTablet ? 500 : 400,
            ),
            decoration: BoxDecoration(
              color: IColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color:IColors.cardBorder.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: IColors.darkTeal.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 40 : 32),
              child: Column(
                children: [

                  Text(
                    'Número de Turno',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: isTablet ? 30 : 25,
                      color: IColors.darkBlue,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),

                  // Número de ticket
                  Text(
                    'INS-020',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: isTablet ? 90 : 70,
                      color: IColors.darkBlue,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),

                  SizedBox(height: isTablet ? 20 : 15),

                  // Campo para ingresar el dni
                  Text(
                    'Documento: 71560442',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: isTablet ? 30 : 20,
                      color: IColors.darkBlue,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),

                  SizedBox(height: isTablet ? 35 : 30),

                  // Botón principal
                  SizedBox(
                    width: double.infinity,
                    height: isTablet ? 60 : 55,
                    child: ElevatedButton(
                      onPressed: _returnHome, // aqui retorna al inicio
                      style: ElevatedButton.styleFrom(
                        backgroundColor: IColors.primaryTeal,
                        foregroundColor: IColors.white,
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        'Finalizar',
                        style: GoogleFonts.nunito(
                          fontSize: isTablet ? 25 : 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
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


