import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/crypto.dart';

class ApiService {
  static const String apiUrl = "https://api.coinlore.net/api/tickers/";

  Future<List<Crypto>> getCryptos() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      List cryptoList = jsonData['data'];
      print(cryptoList[0]); // Tambahkan ini

      return cryptoList.map((e) => Crypto.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}
