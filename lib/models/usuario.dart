// ignore_for_file: public_member_api_docs, sort_constructors_first
class Usuario {
  String nombre;
  int edad;
  List<String> profesiones;

  Usuario({required this.nombre, required this.edad, required this.profesiones})
    : assert(nombre != '', 'El nombre no puede estar vacio'),
      assert(edad != 0, 'La edad no puede ser 0'),
      assert(profesiones.isNotEmpty, 'Las profesiones no pueden estar vacuas');
}
