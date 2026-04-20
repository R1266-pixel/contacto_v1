import '../database/database_helper.dart';
import '../models/contacto.dart';

abstract class ContactoDao {
  Future<int> insertContacto(Contacto c);
  Future<List<Contacto>> getContactos();
  Future<int> updateContacto(Contacto c);
  Future<int> deleteContacto(int id);
}

class ContactoDaoImpl implements ContactoDao {
  @override
  Future<int> insertContacto(Contacto c) async {
    final db = await DatabaseHelper.database;
    return await db.insert('contactos', c.toMap());
  }

  @override
  Future<List<Contacto>> getContactos() async {
    final db = await DatabaseHelper.database;
    final maps = await db.query('contactos');
    return maps.map((e) => Contacto.fromMap(e)).toList();
  }

  @override
  Future<int> updateContacto(Contacto c) async {
    final db = await DatabaseHelper.database;
    return await db.update(
      'contactos',
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
  }

  @override
  Future<int> deleteContacto(int id) async {
    final db = await DatabaseHelper.database;
    return await db.delete('contactos', where: 'id = ?', whereArgs: [id]);
  }
}
