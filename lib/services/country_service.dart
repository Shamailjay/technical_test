import 'dart:convert';
import 'package:http/http.dart' as http;

class CountryService {
  static const _url = 'https://restcountries.com/v3.1/all?fields=name';

  static Future<List<String>> fetchCountries() async {
    final res = await http.get(Uri.parse(_url));

    if (res.statusCode != 200) {
      throw Exception('Failed to load countries');
    }

    final data = jsonDecode(res.body) as List<dynamic>;
    final countries = <String>[];

    for (final item in data) {
      final map = item as Map<String, dynamic>;
      final nameObj = map['name'] as Map<String, dynamic>?;
      final common = nameObj?['common']?.toString();
      if (common != null && common.trim().isNotEmpty) {
        countries.add(common.trim());
      }
    }

    countries.sort();
    return countries;
  }
}
