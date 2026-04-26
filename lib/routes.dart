import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/shop_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/shopping_cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/signup_success_screen.dart';

class AppRoutes {
  static final router = GoRouter(
    initialLocation: '/sign-in',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/shop',
        builder: (context, state) => const ShopScreen(),
      ),
      GoRoute(
        path: '/product-details',
        builder: (context, state) => const ProductDetailsScreen(),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const ShoppingCartScreen(),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/order-history',
        builder: (context, state) => const OrderHistoryScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const UserProfileScreen(),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/sign-up',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/signup-success',
        builder: (context, state) => const SignupSuccessScreen(),
      ),
    ],
  );
}
