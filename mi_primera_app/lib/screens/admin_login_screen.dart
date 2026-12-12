import 'package:material_ui/material_ui.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'credit_screen.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() =>
      _AdminLoginScreenState();
}

class _AdminLoginScreenState
    extends State<AdminLoginScreen> {
  final storage = const FlutterSecureStorage();

  static const pinKey = 'virtuosa_admin_pin';
  static const attemptsKey = 'virtuosa_admin_attempts';
  static const lockKey = 'virtuosa_admin_lock';

  String pin = '';
  String confirmPin = '';

  bool loading = true;
  bool processing = false;
  bool firstAccess = false;
  bool hidePin = true;
  bool storageReady = false;

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    checkPin();
  }

  Future<void> checkPin() async {
    try {
      final savedPin = await storage.read(key: pinKey);

      if (!mounted) return;

      setState(() {
        firstAccess = savedPin == null;
        storageReady = true;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        storageReady = false;
        errorMessage =
            'No se pudo acceder al almacenamiento seguro.';
      });
    }
  }

  Future<void> accessAdmin() async {
    if (processing || !storageReady) return;

    FocusScope.of(context).unfocus();

    final enteredPin = pin.trim();
    final enteredConfirmation = confirmPin.trim();

    if (!RegExp(r'^[0-9]{6}$').hasMatch(enteredPin)) {
      setState(() {
        errorMessage =
            'Ingrese un PIN de exactamente 6 dígitos.';
      });
      return;
    }

    setState(() {
      processing = true;
      errorMessage = null;
    });

    try {
      final savedPin = await storage.read(key: pinKey);

      if (!mounted) return;

      if (savedPin == null) {
        if (!firstAccess ||
            enteredPin != enteredConfirmation) {
          setState(() {
            errorMessage = 'Los PIN no coinciden.';
          });
          return;
        }

        await storage.write(
          key: pinKey,
          value: enteredPin,
        );

        await storage.delete(key: attemptsKey);
        await storage.delete(key: lockKey);

        if (!mounted) return;

        setState(() {
          firstAccess = false;
        });
      } else {
        final lockValue =
            await storage.read(key: lockKey);

        final lockedUntil =
            int.tryParse(lockValue ?? '') ?? 0;

        final now =
            DateTime.now().millisecondsSinceEpoch;

        if (!mounted) return;

        if (now < lockedUntil) {
          final seconds =
              ((lockedUntil - now) / 1000).ceil();

          setState(() {
            errorMessage =
                'Acceso bloqueado. Espere $seconds segundos.';
          });

          return;
        }

        if (lockedUntil > 0) {
          await storage.delete(key: lockKey);
          await storage.delete(key: attemptsKey);
        }

        if (enteredPin != savedPin) {
          final attemptsValue =
              await storage.read(key: attemptsKey);

          final attempts =
              (int.tryParse(attemptsValue ?? '') ?? 0) + 1;

          await storage.write(
            key: attemptsKey,
            value: attempts.toString(),
          );

          if (attempts >= 5) {
            final blockedUntil = DateTime.now()
                .add(const Duration(minutes: 1))
                .millisecondsSinceEpoch;

            await storage.write(
              key: lockKey,
              value: blockedUntil.toString(),
            );

            if (!mounted) return;

            setState(() {
              errorMessage =
                  'Demasiados intentos. Espere 1 minuto.';
            });
          } else {
            if (!mounted) return;

            setState(() {
              errorMessage =
                  'PIN incorrecto. Intentos restantes: '
                  '${5 - attempts}';
            });
          }

          return;
        }

        await storage.delete(key: attemptsKey);
        await storage.delete(key: lockKey);
      }

      if (!mounted) return;

      // Esperar a que Flutter complete el cuadro actual.
      await WidgetsBinding.instance.endOfFrame;

      if (!mounted) return;

      // Abrir la administración sin reemplazar
      // inmediatamente la pantalla de acceso.
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const CreditScreen(),
        ),
      );

      if (!mounted) return;

      // Regresar al catálogo al cerrar la administración.
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage =
            'No se pudo verificar el acceso privado.';
      });
    } finally {
      if (mounted) {
        setState(() {
          processing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.amber,
        title: const Text('Acceso privado'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 400,
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.admin_panel_settings,
                        color: Colors.amber,
                        size: 75,
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'VIRTUOSA',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Administración privada',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        firstAccess
                            ? 'Configure su PIN de seguridad'
                            : 'Ingrese su PIN de seguridad',
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 20),

                      TextField(
                        enabled:
                            !processing && storageReady,
                        obscureText: hidePin,
                        maxLength: 6,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          pin = value;
                        },
                        decoration: InputDecoration(
                          labelText: 'PIN de 6 dígitos',
                          prefixIcon:
                              const Icon(Icons.lock),
                          border:
                              const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePin
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: processing
                                ? null
                                : () {
                                    setState(() {
                                      hidePin = !hidePin;
                                    });
                                  },
                          ),
                        ),
                      ),

                      if (firstAccess) ...[
                        const SizedBox(height: 10),

                        TextField(
                          enabled:
                              !processing && storageReady,
                          obscureText: true,
                          maxLength: 6,
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            confirmPin = value;
                          },
                          decoration: const InputDecoration(
                            labelText: 'Confirmar PIN',
                            prefixIcon:
                                Icon(Icons.lock_outline),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],

                      if (errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            errorMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.amber,
                            padding: const EdgeInsets.all(18),
                          ),
                          icon: const Icon(Icons.lock_open),
                          label: Text(
                            processing
                                ? 'Verificando...'
                                : firstAccess
                                    ? 'Guardar PIN e ingresar'
                                    : 'Ingresar',
                          ),
                          onPressed:
                              processing || !storageReady
                                  ? null
                                  : accessAdmin,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Área exclusiva de administración',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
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
