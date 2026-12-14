import '../models/florist.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../models/user_profile.dart';
import '../models/weather_data.dart';
import '../config/constants.dart';

/// Apstraktni ugovor za pristup podacima (Repository pattern).
///
/// U KT2 fazi implementira ga lokalni [FirestoreService] zasnovan na
/// `SharedPreferences`, dok se u KT3 fazi bez izmena u UI i Provider sloju
/// može zameniti pravom Firebase Cloud Firestore implementacijom.
abstract class DataRepository {
  Future<void> init();

  // Florists CRUD
  Future<List<Florist>> getFlorists();
  Future<Florist?> getFloristById(String id);
  Future<void> addFlorist(Florist florist);
  Future<void> deleteFlorist(String shopId);

  // Products CRUD
  Future<List<Product>> getProducts();
  Future<List<Product>> getProductsByShop(String shopId);
  Future<Product?> getProductById(String id);
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(String id);

  // Orders CRUD
  Future<List<OrderModel>> getAllOrders();
  Future<List<OrderModel>> getOrdersByUser(String userId);
  Future<void> createOrder(OrderModel order);
  Future<void> updateOrderStatus(String orderId, String newStatus);

  // Users
  Future<UserProfile?> getUserProfile(String userId);
  Future<void> saveUserProfile(UserProfile user);
}

/// Rezultat obrade kartičnog plaćanja (Stripe PaymentIntent tok).
class StripePaymentResult {
  final bool isSuccess;
  final String? paymentIntentId;
  final String? errorMessage;
  final DateTime timestamp;

  StripePaymentResult({
    required this.isSuccess,
    this.paymentIntentId,
    this.errorMessage,
    required this.timestamp,
  });
}

/// Apstraktni ugovor za procesiranje online plaćanja.
abstract class PaymentGateway {
  Future<StripePaymentResult> processPayment({
    required double amount,
    required String currency,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required String cardholderName,
  });
}

/// Apstraktni ugovor za preuzimanje meteoroloških podataka.
abstract class WeatherRepository {
  Future<WeatherData> fetchWeather({String city = AppConstants.defaultCity});
}
