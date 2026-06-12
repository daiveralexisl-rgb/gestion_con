import 'dart:io';

void main() {
  List<Map<String, dynamic>> contactos = [];

  print("¿Cuántos contactos desea registrar?");
  int cantidad = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < cantidad; i++) {
    print("\nContacto ${i + 1}");

    print("ID:");
    int id = int.parse(stdin.readLineSync()!);

    print("Nombre:");
    String nombre = stdin.readLineSync()!;

    print("Teléfono:");
    String telefono = stdin.readLineSync()!;

    print("Correo:");
    String correo = stdin.readLineSync()!;

    print("Ciudad:");
    String ciudad = stdin.readLineSync()!;

    contactos.add({
      "id": id,
      "nombre": nombre,
      "telefono": telefono,
      "correo": correo,
      "ciudad": ciudad,
    });
  }

  print("\n=== CONTACTOS REGISTRADOS ===");

  for (var contacto in contactos) {
    print("ID: ${contacto["id"]}");
    print("Nombre: ${contacto["nombre"]}");
    print("Teléfono: ${contacto["telefono"]}");
    print("Correo: ${contacto["correo"]}");
    print("Ciudad: ${contacto["ciudad"]}");
    print("------------------");
  }

  print("\nIngrese el nombre a buscar:");
  String buscar = stdin.readLineSync()!;

  bool encontrado = false;

  for (var contacto in contactos) {
    if (contacto["nombre"].toLowerCase() == buscar.toLowerCase()) {
      print("\nContacto encontrado:");
      print(contacto);
      encontrado = true;
    }
  }

  if (!encontrado) {
    print("Contacto no encontrado.");
  }

  print("\nTotal de contactos registrados: ${contactos.length}");

  contactos.sort((a, b) => a["nombre"].compareTo(b["nombre"]));

  print("\n=== CONTACTOS ORDENADOS ===");

  for (var contacto in contactos) {
    print(contacto["nombre"]);
  }
}
