import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class SecureStorage {
  final _storage = FlutterSecureStorage();  

  Future writeSecureData(String key, String value) async {
    await _storage.write(key: key, value: value);
    print('key: $key, value: $value');
  }

  Future readSecureData(String key)async{
    var readSecureData = await _storage.read(key: key);
    return readSecureData;
  }
  Future deleteSecureData(String key)async{
    await _storage.delete(key: key);
    
  }
}