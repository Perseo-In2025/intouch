import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intouch/screen/tabs/carnet_tabs.dart';
import 'package:intouch/screen/tabs/dni_tabs.dart';
import 'package:intouch/screen/tabs/pasaporte_tabs.dart';
import 'package:intouch/util/colors.dart';

class DocumentTestScreen extends StatefulWidget {
  const DocumentTestScreen({super.key});

  @override
  State<DocumentTestScreen> createState() => _DocumentTestScreenState();
}

class _DocumentTestScreenState extends State<DocumentTestScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;
  late TabController _tabController;

  // 👈 NUEVO: Keys para acceder a los widgets de cada tab
  final GlobalKey<CarnetTabsState> _carnetKey = GlobalKey<CarnetTabsState>();
  final GlobalKey<PasaporteTabsState> _pasaporteKey = GlobalKey<PasaporteTabsState>();

  final List<TabData> _tabs = [
    TabData(label: "DNI"),
    TabData(label: "CARNET"),
    TabData(label: "PASAPORTE"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    _tabController.addListener(() {
      if (_selectedIndex != _tabController.index) {
        setState(() {
          _selectedIndex = _tabController.index;
        });

        // 👈 NUEVO: Manejar focus y unfocus según el tab seleccionado
        _handleFocusForCurrentTab();
      }
    });
  }

  // 👈 ACTUALIZADO: Método para manejar focus/unfocus según el tab seleccionado
  void _handleFocusForCurrentTab() {
    // Primero quitar focus de todos los campos
    _unfocusAllTabs();

    // Luego activar focus solo en el tab actual si es necesario
    Future.microtask(() {
      if (_tabController.index == 1) { // CARNET tab
        _carnetKey.currentState?.activateFocus();
      } else if (_tabController.index == 2) { // PASAPORTE tab
        _pasaporteKey.currentState?.activateFocus();
      }
    });
  }

  // 👈 NUEVO: Método para quitar focus de todos los campos
  void _unfocusAllTabs() {
    _carnetKey.currentState?.removeFocus();
    _pasaporteKey.currentState?.removeFocus();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Center(
          child: Image.asset(
            "assets/logo_insalud.png",
            height: 40,
            fit: BoxFit.contain,
          ),
        ),
        centerTitle: true,
      ),
      body: Center( // 👈 Centramos la tarjeta en la pantalla
        child: Card(
          color: Colors.white,
          margin: const EdgeInsets.all(90), // Margen exterior de la tarjeta
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20), // 👈 Padding interno de la tarjeta (¡esto es clave!)
            child: Column(
              mainAxisSize: MainAxisSize.min, // Para que no ocupe toda la pantalla
              children: [
                // ICONO
                Container(
                  width: 70,
                  height: 70,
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
                    size: 35,
                    color: IColors.darkTeal,
                  ),
                ),
                const SizedBox(height: 25),

                Text(
                  'Ingresa tu N° de Documento',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: IColors.darkBlue,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 20),

                // Header de los documentos (barra de tabs)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: IColors.darkTeal,
                            width: 1,
                          ),
                        ),
                        child: LayoutBuilder( // 👈 Moved LayoutBuilder to wrap the Stack
                          builder: (BuildContext context, BoxConstraints constraints) {
                            final double tabWidth = constraints.maxWidth / 3;
                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                // Sliding indicator
                                AnimatedPositioned(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  left: _selectedIndex * tabWidth,
                                  child: Container(
                                    width: tabWidth,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: IColors.primaryTeal,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: IColors.primaryTeal.withOpacity(0.15),
                                          blurRadius: 12,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: IColors.primaryTeal.withOpacity(0.2),
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                ),
                                // Tab buttons
                                Row(
                                  children: _tabs.asMap().entries.map((entry) {
                                    int index = entry.key;
                                    TabData tab = entry.value;
                                    return _buildModernTab(
                                      index: index,
                                      label: tab.label,
                                    );
                                  }).toList(),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Tab Bar View - 👈 AQUÍ ESTÁ EL CAMBIO PRINCIPAL
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(), // 👈 Deshabilita el deslizamiento lateral
                    children: [
                      const DniTabs(), // Ahora DniTabs NO debe tener su propia tarjeta
                      CarnetTabs(key: _carnetKey), // 👈 Agregado key para acceder al estado
                      PasaporteTabs(key: _pasaporteKey), // 👈 Agregado key para acceder al estado
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pop(); // 👈 Retrocede a la pantalla anterior
        },
        backgroundColor: IColors.primaryTeal,
        child: const Icon(
          Icons.arrow_back,
          color: Colors.white,
        ),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat, // 👈 Esquina inferior izquierda
    );
  }


  Widget _buildModernTab({
    required int index,
    required String label,
  }) {
    final bool isSelected = _selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          _tabController.animateTo(index);
        },
        child: Container(
          height: 48,
          alignment: Alignment.center,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: GoogleFonts.nunito(
                    fontSize: 25,
                    color: isSelected ? Colors.white : Colors.black, // 👈 Color dinámico
                    fontWeight: FontWeight.w700,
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
  final String label;
  TabData({required this.label});
}