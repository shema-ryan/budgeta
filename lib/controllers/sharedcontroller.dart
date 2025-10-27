import 'package:shared_preferences/shared_preferences.dart';

Future<SharedPreferences> getSharedValues() async =>
    await SharedPreferences.getInstance();
// 
Future<void> insertOnBoardingState({required (String, bool) value}) async {
  try {
    final shared = await getSharedValues();
    await shared.setBool(value.$1, value.$2);
  } catch (e) {
    rethrow;
  }
}
// insert Username
Future<void> insertName({required (String, String) userName}) async {
  try {
    final shared = await getSharedValues();
    await shared.setString(userName.$1, userName.$2);
  } catch (e) {
    rethrow;
  }
}
