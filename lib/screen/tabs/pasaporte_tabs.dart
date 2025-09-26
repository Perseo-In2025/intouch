import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intouch/screen/ticket_screen.dart';
import 'package:intouch/util/colors.dart';

class PasaporteTabs extends StatefulWidget {
  const PasaporteTabs({super.key});

  @override
  State<PasaporteTabs> createState() => PasaporteTabsState();
}

class PasaporteTabsState extends State<PasaporteTabs> with AutomaticKeepAliveClientMixin {
  final TextEditingController _pasaporteController = TextEditingController();
  final FocusNode _focusNode = FocusNode(); // 👈 Agregado FocusNode

  @override
  bool get wantKeepAlive => true; // 👈 Mantiene el estado del widget

  @override
  void initState() {
    super.initState();
    // 👈 Agregado: Listener para actualizar el estado cuando cambie el texto
    _pasaporteController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _pasaporteController.removeListener(() {
      setState(() {});
    }); // 👈 Buena práctica: remover el listener al disposing
    _pasaporteController.dispose();
    _focusNode.dispose(); // 👈 Dispose del FocusNode
    super.dispose();
  }

  void _onDoneTapped() {
    print("PASAPORTE completado: ${_pasaporteController.text}");
  }
  void _nextScreen(){
    if(_pasaporteController.text.isNotEmpty){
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

  // 👈 NUEVO: Método para activar focus cuando se selecciona el tab
  void activateFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _focusNode.canRequestFocus) {
        _focusNode.requestFocus();
      }
    });
  }

  // 👈 NUEVO: Método para quitar focus
  void removeFocus() {
    if (mounted && _focusNode.hasFocus) {
      _focusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // 👈 Necesario para AutomaticKeepAliveClientMixin

    // Condición: se habilita si el texto no está vacío (cualquier dígito o letra)
    bool isPasaporteValid = _pasaporteController.text.isNotEmpty;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
          child: TextFormField(
            controller: _pasaporteController,
            focusNode: _focusNode, // 👈 Asignar el FocusNode
            readOnly: false, // Habilitado para usar el teclado nativo
            keyboardType: TextInputType.text, // Teclado general para permitir letras y números
            textAlign: TextAlign.center,
            enableInteractiveSelection: false,
            style: GoogleFonts.nunito(
              fontSize: 40.0,
              fontWeight: FontWeight.w700,
              color: IColors.darkBlue,
            ),
            decoration: InputDecoration(
              hintText: "", // Agregado hint para guiar al usuario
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
        // Botón de "Continuar" - se habilita solo si se ha digitado algo (no vacío)
        Padding(
          padding: const EdgeInsets.only(top: 5, bottom: 20),
          child: SizedBox(
            height: 70,
            child: ElevatedButton(
              onPressed: _nextScreen,
              style: ElevatedButton.styleFrom(
                backgroundColor: isPasaporteValid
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
    );
  }
}