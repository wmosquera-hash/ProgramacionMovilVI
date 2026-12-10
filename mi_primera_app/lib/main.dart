import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/jewelry_provider.dart';
import 'providers/appointment_provider.dart';
import 'screens/jewelry_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JewelryProvider()),
        ChangeNotifierProvider(create: (_) => AppointmentProvider()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: JewelryScreen()),
    ),
  );
}
