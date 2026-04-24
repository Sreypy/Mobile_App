import 'package:flutter/material.dart';
import '../services/catalog_service.dart';
import '../models/item.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final service = CatalogService();

  bool loading = true;
  String? error;
  List<Item> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      setState(() {
        loading = true;
        error = null;
      });

      final data = await service.fetchItems();

      setState(() {
        items = data;
      });
    } catch (e) {
      setState(() {
        error = "Something went wrong";
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (error != null) {
      return Scaffold(body: Center(child: Text(error!)));
    }

    if (items.isEmpty) {
      return const Scaffold(body: Center(child: Text("No items found")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Catalog")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(items[index].name));
        },
      ),
    );
  }
}
