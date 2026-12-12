import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/jewelry_provider.dart';
import 'providers/appointment_provider.dart';
import 'screens/jewelry_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/credit_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CreditProvider()),
        ChangeNotifierProvider(create: (_) => JewelryProvider()),
        ChangeNotifierProvider(create: (_) => AppointmentProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: JewelryScreen(),
      ),
    ),
  );
}
