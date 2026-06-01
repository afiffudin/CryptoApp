import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/crypto.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService apiService = ApiService();

  late Future<List<Crypto>> cryptos;

  @override
  void initState() {
    super.initState();
    cryptos = apiService.getCryptos();
  }

  void refreshData() {
    setState(() {
      cryptos = apiService.getCryptos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crypto Currency"), centerTitle: true),

      body: Column(
        children: [
          const SizedBox(height: 10),

          ElevatedButton(onPressed: refreshData, child: const Text("Refresh")),

          Expanded(
            child: FutureBuilder<List<Crypto>>(
              future: cryptos,

              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                List<Crypto> data = snapshot.data!;

                return ListView.builder(
                  itemCount: data.length,

                  itemBuilder: (context, index) {
                    Crypto crypto = data[index];

                    return Card(
                      child: ListTile(
                        leading: Text(
                          crypto.rank,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),

                        title: Text(crypto.name),

                        subtitle: Text(crypto.symbol),

                        trailing: Text(
                          crypto.priceUsd,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
