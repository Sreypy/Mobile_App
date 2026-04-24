import '../models/item.dart';

class CatalogService {
  Future<List<Item>> fetchItems() async {
    await Future.delayed(const Duration(seconds: 2));

    // simulate empty or error:
    return [Item(id: '1', name: 'Apple'), Item(id: '2', name: 'Banana')];
  }
}
