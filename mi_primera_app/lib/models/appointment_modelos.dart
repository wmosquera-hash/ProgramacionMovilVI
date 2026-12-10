class Appointment {
  final String nombre;
  final String categoria;
  final String dia;
  final String hora;

  Appointment({
    required this.nombre,
    required this.categoria,
    required this.dia,
    required this.hora,
  });

  // Convertir una cita a formato JSON.
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'categoria': categoria,
      'dia': dia,
      'hora': hora,
    };
  }

  // Recuperar una cita desde JSON.
  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      nombre: json['nombre'] as String,
      categoria: json['categoria'] as String,
      dia: json['dia'] as String,
      hora: json['hora'] as String,
    );
  }
}