void main() {
  List<Map<String, dynamic>> contactos = [
    {
      "id": 1,
      "nombre": "Carlos Pérez",
      "telefono": "3001234567",
      "correo": "carlos@gmail.com",
      "ciudad": "Medellín",
    },
    {
      "id": 2,
      "nombre": "Ana Torres",
      "telefono": "3104567890",
      "correo": "ana@gmail.com",
      "ciudad": "Bogotá",
    },
    {
      "id": 3,
      "nombre": "Laura Gómez",
      "telefono": "3209876543",
      "correo": "laura@gmail.com",
      "ciudad": "Medellín",
    },
  ];

  contactos.add({
    "id": 4,
    "nombre": "Miguel Rojas",
    "telefono": "3112223344",
    "correo": "miguel@gmail.com",
    "ciudad": "Cali",
  });

  print("LISTA DE CONTACTOS");
  for (var contacto in contactos) {
    print("ID: ${contacto["id"]}");
    print("Nombre: ${contacto["nombre"]}");
    print("Teléfono: ${contacto["telefono"]}");
    print("Correo: ${contacto["correo"]}");
    print("Ciudad: ${contacto["ciudad"]}");
    print("----------------------");
  }

  String nombreBuscar = "Ana Torres";
  bool encontrado = false;

  for (var contacto in contactos) {
    if (contacto["nombre"] == nombreBuscar) {
      print("\nContacto encontrado:");
      print(contacto);
      encontrado = true;
    }
  }

  if (!encontrado) {
    print("Contacto no encontrado.");
  }

  String ciudadBuscar = "Medellín";
  print("\nContactos de $ciudadBuscar:");

  bool hayCiudad = false;

  for (var contacto in contactos) {
    if (contacto["ciudad"] == ciudadBuscar) {
      print(contacto["nombre"]);
      hayCiudad = true;
    }
  }

  if (!hayCiudad) {
    print("No hay contactos en esa ciudad.");
  }

  int idActualizar = 1;

  for (var contacto in contactos) {
    if (contacto["id"] == idActualizar) {
      contacto["telefono"] = "3000000000";
      print("\nTeléfono actualizado correctamente.");
    }
  }

  int idEliminar = 4;

  contactos.removeWhere((contacto) => contacto["id"] == idEliminar);

  print("Contacto eliminado correctamente.");

  print("\nTotal de contactos registrados: ${contactos.length}");

  contactos.sort((a, b) => a["nombre"].compareTo(b["nombre"]));

  print("\nCONTACTOS ORDENADOS:");

  for (var contacto in contactos) {
    print(contacto["nombre"]);
  }
}
