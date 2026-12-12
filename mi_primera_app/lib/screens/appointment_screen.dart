import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/appointment_modelos.dart';
import '../providers/appointment_provider.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();

  String categoriaSeleccionada = 'Anillos';
  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;

  bool _guardando = false;

  @override
  void dispose() {
    nombreController.dispose();
    super.dispose();
  }

  Future<void> _reservarCita() async {
    if (_guardando) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (fechaSeleccionada == null || horaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, selecciona la fecha y la hora'),
        ),
      );
      return;
    }

    final fecha = fechaSeleccionada!;
    final hora = horaSeleccionada!;

    final fechaHora = DateTime(
      fecha.year,
      fecha.month,
      fecha.day,
      hora.hour,
      hora.minute,
    );

    if (!fechaHora.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona una fecha y hora futuras')),
      );
      return;
    }

    final nombre = nombreController.text.trim();

    final nuevaCita = Appointment(
      nombre: nombre,
      categoria: categoriaSeleccionada,
      dia: '${fecha.day}/${fecha.month}/${fecha.year}',
      hora: hora.format(context),
    );

    setState(() => _guardando = true);

    try {
      await Provider.of<AppointmentProvider>(
        context,
        listen: false,
      ).agregarCita(nuevaCita);
    } catch (e) {
      if (!mounted) return;

      setState(() => _guardando = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar la cita. Intenta nuevamente.'),
        ),
      );
      return;
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('¡Lista, $nombre! Tu cita VIP está reservada ✨')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservar cita VIP 💎')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Tu nombre',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final nombre = value?.trim() ?? '';

                  if (nombre.isEmpty) {
                    return 'Por favor, ingresa tu nombre';
                  }

                  if (nombre.length < 3) {
                    return 'El nombre debe tener al menos 3 caracteres';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text('¿Qué quieres ver?'),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Anillos', 'Collares', 'Aretes'].map((cat) {
                  return ChoiceChip(
                    label: Text(cat),
                    selected: categoriaSeleccionada == cat,
                    onSelected: (_) {
                      setState(() {
                        categoriaSeleccionada = cat;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  fechaSeleccionada == null
                      ? 'Seleccionar fecha'
                      : '${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}',
                ),
                onPressed: () async {
                  final ahora = DateTime.now();

                  final hoy = DateTime(ahora.year, ahora.month, ahora.day);

                  final fecha = await showDatePicker(
                    context: context,
                    initialDate: fechaSeleccionada ?? hoy,
                    firstDate: hoy,
                    lastDate: DateTime(2030, 12, 31),
                  );

                  if (fecha != null && mounted) {
                    setState(() {
                      fechaSeleccionada = fecha;
                    });
                  }
                },
              ),

              const SizedBox(height: 10),

              ElevatedButton.icon(
                icon: const Icon(Icons.access_time),
                label: Text(
                  horaSeleccionada == null
                      ? 'Seleccionar hora'
                      : horaSeleccionada!.format(context),
                ),
                onPressed: () async {
                  final hora = await showTimePicker(
                    context: context,
                    initialTime: horaSeleccionada ?? TimeOfDay.now(),
                  );

                  if (hora != null && mounted) {
                    setState(() {
                      horaSeleccionada = hora;
                    });
                  }
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: _guardando ? null : _reservarCita,
                child: Text(
                  _guardando ? 'Guardando cita...' : 'Reservar mi cita VIP',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
