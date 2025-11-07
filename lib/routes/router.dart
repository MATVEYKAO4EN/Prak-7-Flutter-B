import 'package:go_router/go_router.dart';
import '../screens/auth_screen.dart';
import '../screens/categories_screen.dart';
import '../screens/products_screen.dart';
import '../screens/add_category_screen.dart';
import '../screens/add_product_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/auth',
  routes: [
    GoRoute(
      path: '/auth',
      name: 'auth',
      builder: (context, state) => AuthScreen(),
    ),
    GoRoute(
      path: '/categories',
      name: 'categories',
      builder: (context, state) => CategoriesScreen(),
    ),
    GoRoute(
      path: '/products/:categoryId',
      name: 'products',
      builder: (context, state) => ProductsScreen(
        categoryId: state.pathParameters['categoryId']!,
      ),
    ),
    GoRoute(
      path: '/add-category',
      name: 'addCategory',
      builder: (context, state) => AddCategoryScreen(),
    ),
    GoRoute(
      path: '/add-product/:categoryId',
      name: 'addProduct',
      builder: (context, state) => AddProductScreen(
        categoryId: state.pathParameters['categoryId']!,
      ),
    ),
  ],
);