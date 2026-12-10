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
  final nombreController = TextEditingController();
  String categoriaSeleccionada = 'Anillos';
DateTime? fechaSeleccionada;
TimeOfDay? horaSeleccionada;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservar cita VIP 💎')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Tu nombre'),
            ),
            const SizedBox(height: 20),
            const Text('¿Qué quieres ver?'),
            Row(
              children: ['Anillos', 'Collares', 'Aretes'].map((cat) {
                return Padding(
                  padding: const EdgeInsets.all(4),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: categoriaSeleccionada == cat,
                    onSelected: (_) {
                      setState(() => categoriaSeleccionada = cat);
                    },
                  ),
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
    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaSeleccionada ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (fecha != null && mounted) {
      setState(() => fechaSeleccionada = fecha);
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
      setState(() => horaSeleccionada = hora);
    }
  },
),

const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (nombreController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Por favor, ingresa tu nombre'),
    ),
  );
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

final nuevaCita = Appointment(
  nombre: nombreController.text.trim(),
  categoria: categoriaSeleccionada,
  dia: '${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}',
  hora: horaSeleccionada!.format(context),
);
                try {
  await Provider.of<AppointmentProvider>(context, listen: false)
      .agregarCita(nuevaCita);
} catch (e) {
  if (!context.mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('No se pudo guardar la cita. Intenta nuevamente.'),
    ),
  );
  return;
}

if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        '¡Lista, ${nombreController.text}! Tu cita VIP está reservada ✨'),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Reservar mi cita VIP'),
            ),
          ],
        ),
      ),
    );
  }
}
