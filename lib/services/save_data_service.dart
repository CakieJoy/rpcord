// Paketi içe aktarın
import 'package:rpcord/pages/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Veri kaydetme fonksiyonu
Future<void> saveData() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  
  await prefs.setString('app-id-data', app_id.text);
  await prefs.setString('rpc-state-data', rpc_state.text);
  await prefs.setString('rpc-detail-data', rpc_details.text);
  await prefs.setString('rpc-image-data', rpc_image.text);
}

Future<String?> readData(String key) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(key);}