//ignore_for_file: avoid_print
void main() {
  List<String> estudiantes = ["Carlos", "Ana", "Pedro"];
  print(estudiantes);

  //tamaño de mi lista
  print(estudiantes.length);

  //Agregar elementos
  estudiantes.add("María");
  print(estudiantes);

  //Agregar en una posición
  estudiantes.insert(1, "Luis");
  print(estudiantes);

  //Modificar un estudiante
  estudiantes[0] = "Walter";
  print(estudiantes);

  //Eliminar elementos por nombre
  estudiantes.remove("Pedro");
  print(estudiantes);

  //Eliminar por posición
  estudiantes.removeAt(2);
  print(estudiantes);

  // Buscar
  print(estudiantes.contains("Luis"));

  //Ordenar Alfabéticamente
  estudiantes.sort();
  print(estudiantes);
  print("************");

  //Recorrer una lista con for
  for (int i = 0; i < estudiantes.length; i++) {
    print(estudiantes[i]);
  }
  print("************");

  //Recorrer lista con for-in
  for (String estudiante in estudiantes) {
    print(estudiante);
  }

  estudiantes.clear();
  print(estudiantes);

  //Agregar varios elementos
  estudiantes.addAll(["Luis", "Rosa", "Tuti"]);
  print(estudiantes);

  //Como invertir el orden de los elementos
  estudiantes = estudiantes.reversed.toList();
  print(estudiantes);

  //Length
  print(estudiantes.length);
}
