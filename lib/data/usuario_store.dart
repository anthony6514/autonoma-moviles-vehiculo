// Almacén global simple para guardar el usuario registrado en memoria
class UsuarioStore {
  static final UsuarioStore _instancia = UsuarioStore._internal();
  factory UsuarioStore() => _instancia;
  UsuarioStore._internal();

  String correo = '';
  String contrasena = '';
  String nick = '';
  String edad = '';
}
