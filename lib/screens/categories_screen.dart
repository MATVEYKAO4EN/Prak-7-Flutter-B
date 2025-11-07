import 'package:flutter/material.dart';
import '../widgets/category_card.dart';
import '../data/data_service.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatefulWidget {
  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final DataService _dataService = DataService();

  void _refresh() {
    setState(() {});
  }

  void _logout(BuildContext context) {
    context.go('/auth');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Категории продуктов'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _dataService.categories.length,
        itemBuilder: (context, index) {
          final category = _dataService.categories[index];
          return CategoryCard(
            category: category,
              onTap: () {
                context.push('/products/${category.id}');
              }
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.push('/add-category').then((_) => _refresh());
          },
        child: Icon(Icons.add),
        tooltip: 'Добавить категорию',
      ),
    );
  }
}