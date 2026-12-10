import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/appointment_modelos.dart';

class AppointmentProvider extends ChangeNotifier {
  List<Appointment> citas = [];

  // Recuperar las citas almacenadas.
  Future<void> cargarCitas() async {
    final prefs = await SharedPreferences.getInstance();
    final datos = prefs.getString('citas_vip');

    if (datos != null) {
      final List<dynamic> lista = jsonDecode(datos);

      citas = lista
          .map((item) => Appointment.fromJson(item))
          .toList();

      notifyListeners();
    }
  }

  // Guardar las citas en el almacenamiento local.
  Future<void> guardarCitas() async {
    final prefs = await SharedPreferences.getInstance();

    final datos = jsonEncode(
      citas.map((cita) => cita.toJson()).toList(),
    );

    final guardado = await prefs.setString('citas_vip', datos);

    if (!guardado) {
      throw StateError('No se pudieron guardar las citas');
    }
  }

  // Registrar una nueva cita.
  Future<void> agregarCita(Appointment nuevaCita) async {
    citas.add(nuevaCita);

    try {
      await guardarCitas();
    } catch (_) {
      citas.remove(nuevaCita);
      rethrow;
    }

    notifyListeners();
  }
}
