import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intouch/screen/document_test_screen.dart';
import 'package:intouch/screen/ticket_screen.dart';
import 'package:intouch/util/colors.dart';

class DocumentScreen extends StatefulWidget {
  const DocumentScreen({super.key});

  @override
  State<DocumentScreen> createState() => _DocumentScreenState();
}

class _DocumentScreenState extends State<DocumentScreen>with TickerProviderStateMixin {

  int _selectedIndex = 0;
  late TabController _tabController;

  final List<TabData> _tabs = [
    TabData(icon: Icons.badge_rounded, label: "DNI"),
    TabData(icon: Icons.credit_card_rounded, label: "CARNET"),
    TabData(icon: Icons.card_membership_rounded, label: "PASAPORTE"),
  ];

  final TextEditingController _dniController = TextEditingController(); // controlador para el textfield
  final FocusNode _focusNode = FocusNode();



  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _continueSurvey(){
    if (_dniController.text.isNotEmpty) {
      String dniIngresado = _dniController.text;
      Navigator.push(context,
        MaterialPageRoute(builder: (context) => TicketScreen())
      );
      print('DNI capturado ${dniIngresado}');
    }
  }

  void _onNumberPressed(String number) {
    setState(() {
      if (_dniController.text.length < 8) { // DNI peruano tiene 8 dígitos
        _dniController.text += number;
      }
    });
  }

  void _onDeletePressed() {
    setState(() {
      if (_dniController.text.isNotEmpty) {
        _dniController.text = _dniController.text.substring(0, _dniController.text.length - 1);
      }
    });
  }

  void _onClearPressed() {
    setState(() {
      _dniController.clear();
    });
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
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 40.0 : 20.0,
                    vertical: isTablet ? 30.0 : 20.0,
                  ),
                  child: Column(
                    children: [
                      _buildHeader(isTablet, isLandscape),
                      SizedBox(height: isLandscape ? 20 : 40),
                      _buildMainContent(isTablet, isLandscape), // contenido principal
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => {Navigator.pop(context)},
        child: const Icon(Icons.home),
      ),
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
          // Tarjeta principal
          Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: isTablet ? 500 : 380,
            ),
            decoration: BoxDecoration(
              color: IColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: IColors.cardBorder.withOpacity(0.3),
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
              padding: EdgeInsets.all(isTablet ? 30 : 24),
              child: Column(
                children: [
                  // Icono médico
                  Container(
                    width: isTablet ? 70 : 60,
                    height: isTablet ? 70 : 60,
                    decoration: BoxDecoration(
                      color: IColors.backgroundLight,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: IColors.primaryTeal.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      Icons.people,
                      size: isTablet ? 35 : 30,
                      color: IColors.darkTeal,
                    ),
                  ),
                  SizedBox(height: isTablet ? 25 : 20),
                  // Tabs

                  // Texto
                  Text('Ingresa tu N° de Documento',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.nunito(
                      fontSize: isTablet ? 30 : 20,
                      fontWeight: FontWeight.w600,
                      color: IColors.darkBlue,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: isTablet ? 30 : 25),

                  // Resultado de los Tabs


                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget de la calculadora
  Widget _buildCalculator(bool isTablet, bool isLandscape) {
    final buttonSize = isTablet ? 65.0 : 55.0;
    final spacing = isTablet ? 12.0 : 8.0;

    return Container(
      padding: EdgeInsets.all(spacing),
      decoration: BoxDecoration(
        color: IColors.backgroundLight.withOpacity(0.5),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: IColors.primaryTeal.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Primera fila: 1, 2, 3
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCalculatorButton('1', buttonSize, isTablet),
              _buildCalculatorButton('2', buttonSize, isTablet),
              _buildCalculatorButton('3', buttonSize, isTablet),
            ],
          ),
          SizedBox(height: spacing),

          // Segunda fila: 4, 5, 6
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCalculatorButton('4', buttonSize, isTablet),
              _buildCalculatorButton('5', buttonSize, isTablet),
              _buildCalculatorButton('6', buttonSize, isTablet),
            ],
          ),
          SizedBox(height: spacing),

          // Tercera fila: 7, 8, 9
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCalculatorButton('7', buttonSize, isTablet),
              _buildCalculatorButton('8', buttonSize, isTablet),
              _buildCalculatorButton('9', buttonSize, isTablet),
            ],
          ),
          SizedBox(height: spacing),

          // Cuarta fila: borrar, 0, borrar todo
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSpecialButton(
                icon: Icons.backspace_outlined,
                color: Colors.orange.shade600,
                size: buttonSize,
                isTablet: isTablet,
                onPressed: _onDeletePressed,
              ),
              _buildCalculatorButton('0', buttonSize, isTablet),
              _buildSpecialButton(
                icon: Icons.clear,
                color: Colors.red.shade600,
                size: buttonSize,
                isTablet: isTablet,
                onPressed: _onClearPressed,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Botón individual de la calculadora
  Widget _buildCalculatorButton(String number, double size, bool isTablet) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: IColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: IColors.primaryTeal.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: IColors.darkTeal.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _onNumberPressed(number),
          child: Center(
            child: Text(
              number,
              style: GoogleFonts.nunito(
                fontSize: isTablet ? 35 : 30,
                fontWeight: FontWeight.w800,
                color: IColors.darkBlue,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Botón especial (borrar, limpiar)
  Widget _buildSpecialButton({
    required IconData icon,
    required Color color,
    required double size,
    required bool isTablet,
    required VoidCallback onPressed,
  }) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Center(
            child: Icon(
              icon,
              size: isTablet ? 24 : 20,
              color: color,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernTab({
    required int index,
    required IconData icon,
    required String label,
  }) {
    bool isSelected = _selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          _tabController.animateTo(index);
        },
        child: Container(
          height: 48,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  duration: const Duration(milliseconds: 300),
                  scale: isSelected ? 1.1 : 1.0,
                  child: Icon(
                    icon,
                    size: 20,
                    color: isSelected
                        ? IColors.primaryTeal
                        : Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: GoogleFonts.nunito(
                    fontSize: 20,
                    color: IColors.darkBlue,
                    fontWeight:  FontWeight.w700 ,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



class TabData {
  final IconData icon;
  final String label;

  TabData({required this.icon, required this.label});
}