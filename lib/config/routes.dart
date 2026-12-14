import 'package:flutter/material.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/manage_orders_screen.dart';
import '../screens/admin/manage_products_screen.dart';
import '../screens/admin/manage_shops_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/cart/cart_screen.dart';
import '../screens/checkout/checkout_screen.dart';
import '../screens/main_navigation_screen.dart';
import '../screens/orders/order_history_screen.dart';
import '../screens/profile/edit_profile_screen.dart';
import '../screens/splash_screen.dart';

/// Centralizovana tabela imenovanih ruta aplikacije FloraMarket.
class AppRoutes {
  static const String splash = '/';
  static const String main = '/main';
  static const String login = '/login';
  static const String register = '/register';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderHistory = '/orders';
  static const String editProfile = '/profile/edit';
  static const String adminDashboard = '/admin';
  static const String adminProducts = '/admin/products';
  static const String adminShops = '/admin/shops';
  static const String adminOrders = '/admin/orders';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        main: (_) => const MainNavigationScreen(),
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        cart: (_) => const CartScreen(),
        checkout: (_) => const CheckoutScreen(),
        orderHistory: (_) => const OrderHistoryScreen(),
        editProfile: (_) => const EditProfileScreen(),
        adminDashboard: (_) => const AdminDashboardScreen(),
        adminProducts: (_) => const ManageProductsScreen(),
        adminShops: (_) => const ManageShopsScreen(),
        adminOrders: (_) => const ManageOrdersScreen(),
      };
}
