import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intouch/screen/ticket_screen.dart';
import 'package:intouch/util/colors.dart';

class DniTabs extends StatefulWidget {
  const DniTabs({super.key});

  @override
  State<DniTabs> createState() => _DniTabsState();
}

class _DniTabsState extends State<DniTabs> {
  final TextEditingController _dniController = TextEditingController();

  @override
  void dispose() {
    _dniController.dispose();
    super.dispose();
  }

  void _onNumberTapped(String number) {
    if (_dniController.text.length < 8) {
      setState(() {
        _dniController.text += number;
      });
    }
  }

  void _onBackspaceTapped() {
    if (_dniController.text.isNotEmpty) {
      setState(() {
        _dniController.text =
            _dniController.text.substring(0, _dniController.text.length - 1);
      });
    }
  }

  void _onClearTapped() {
    setState(() {
      _dniController.clear();
    });
  }

  void _onDoneTapped() {
    print("DNI completado: ${_dniController.text}");
  }

  void _nextScreen(){
    if(_dniController.text.length == 8){
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TicketScreen(),
        ),
      );
    }else{
      print('NUllooooooo');
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDniComplete = _dniController.text.length == 8;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
          child: TextFormField(
            controller: _dniController,
            readOnly: true,
            textAlign: TextAlign.center,
            enableInteractiveSelection: false,
            style: GoogleFonts.nunito(
              fontSize: 40.0,
              fontWeight: FontWeight.w700,
              color: IColors.darkBlue,
            ),
            decoration: InputDecoration(
              hintText: "",
              hintStyle: GoogleFonts.nunito(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: IColors.darkBlue,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              filled: true,
              fillColor: IColors.lightTeal,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: IColors.primaryTeal, width: 3),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: IColors.primaryTeal, width: 3),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: IColors.primaryTeal, width: 3),
              ),
            ),
          ),
        ),

        // Teclado
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 25,
                      mainAxisSpacing: 25,
                      childAspectRatio: 1.5,
                    ),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      if (index < 9) {
                        final number = (index + 1).toString();
                        return _buildNumberButton(number);
                      } else if (index == 9) {
                        return _buildClearButton();
                      } else if (index == 10) {
                        return _buildNumberButton("0");
                      } else {
                        return _buildBackspaceButton();
                      }
                    },
                  ),
                ),
                // Botón
                Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 70,
                    child: ElevatedButton(
                      onPressed: _nextScreen,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDniComplete
                            ? IColors.primaryTeal
                            : IColors.primaryTeal.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Continuar",
                        style: GoogleFonts.nunito(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberButton(String number) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () => _onNumberTapped(number),
        borderRadius: BorderRadius.circular(12),
        splashColor: IColors.primaryTeal.withOpacity(0.2),
        highlightColor: IColors.primaryTeal.withOpacity(0.1),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: IColors.primaryTeal, width: 3), // 👈 Borde más fino
            boxShadow: [
              BoxShadow(
                color: IColors.white.withOpacity(0.15), // 👈 Sombra sutil
                blurRadius: 10,
                offset: const Offset(0, 4), // 👈 Sombra hacia abajo
              ),
            ],
          ),
          child: Center(
            child: Text(
              number,
              style: GoogleFonts.nunito(
                fontSize: 40, // tamaño de letra de los números
                fontWeight: FontWeight.w700,
                color: IColors.darkBlue,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: _onBackspaceTapped,
        borderRadius: BorderRadius.circular(12),
        splashColor: Colors.red.withOpacity(0.2),
        highlightColor: Colors.red.withOpacity(0.1),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.red, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.backspace_outlined,
              color: Colors.red,
              size: 35,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildClearButton() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: _onClearTapped,
        borderRadius: BorderRadius.circular(12),
        splashColor: IColors.softGray.withOpacity(0.2),
        highlightColor: IColors.softGray.withOpacity(0.1),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: IColors.softGray, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.cleaning_services_outlined,
              color: IColors.softGray,
              size: 40,
            ),
          ),
        ),
      ),
    );
  }
}