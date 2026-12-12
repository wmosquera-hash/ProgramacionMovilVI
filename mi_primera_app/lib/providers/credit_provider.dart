import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/credit_model.dart';

class CreditProvider extends ChangeNotifier {
  static const int maxRecords = 40;
  static const String storageKey = 'virtuosa_credit_records';

  final List<CreditRecord> _records = [];

  bool _busy = false;
  bool _loaded = false;

  List<CreditRecord> get records =>
      List.unmodifiable(_records);

  int get totalRecords => _records.length;

  int get availableRecords => maxRecords - _records.length;

  bool get isFull => _records.length >= maxRecords;

  bool get isBusy => _busy;

  bool get isLoaded => _loaded;

  double get totalDebt => _records.fold(
        0.0,
        (total, record) => total + record.amount,
      );

  Future<void> loadRecords() async {
    if (_busy) return;

    _busy = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString(storageKey);

      final loadedRecords = <CreditRecord>[];

      if (data != null) {
        final List<dynamic> decoded = jsonDecode(data);

        loadedRecords.addAll(
          decoded.map(
            (item) => CreditRecord.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          ),
        );
      }

      _records
        ..clear()
        ..addAll(loadedRecords);

      _loaded = true;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> _saveRecords(
    List<CreditRecord> records,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(
      records.map((record) => record.toJson()).toList(),
    );

    final saved = await prefs.setString(storageKey, data);

    if (!saved) {
      throw Exception('No se pudieron guardar los registros.');
    }
  }

  Future<String?> addRecord({
    required String customerName,
    required String description,
    required double amount,
  }) async {
    if (_busy || !_loaded) {
      return 'Espere a que se carguen los registros.';
    }

    if (isFull) {
      return 'Capacidad llena. Ha alcanzado el límite de '
          '40 registros. Elimine las ventas canceladas '
          'para registrar nuevas ventas.';
    }

    if (customerName.trim().isEmpty) {
      return 'Ingrese el nombre del cliente.';
    }

    if (description.trim().isEmpty) {
      return 'Ingrese la descripción de la mercadería.';
    }

    if (!amount.isFinite || amount <= 0) {
      return 'Ingrese un valor válido.';
    }

    _busy = true;
    notifyListeners();

    try {
      final record = CreditRecord(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        customerName: customerName.trim(),
        description: description.trim(),
        amount: amount,
        date: DateTime.now(),
      );

      final updatedRecords = [record, ..._records];

      await _saveRecords(updatedRecords);

      _records
        ..clear()
        ..addAll(updatedRecords);

      return null;
    } catch (e) {
      return 'No se pudo guardar la venta a crédito.';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<String?> deleteRecord(String id) async {
    if (_busy || !_loaded) {
      return 'Espere un momento.';
    }

    _busy = true;
    notifyListeners();

    try {
      final updatedRecords = _records
          .where((record) => record.id != id)
          .toList();

      await _saveRecords(updatedRecords);

      _records
        ..clear()
        ..addAll(updatedRecords);

      return null;
    } catch (e) {
      return 'No se pudo eliminar el registro.';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
