// main.dart
import 'package:flutter/material.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/auth/onboarding_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/renter/home_screen.dart';
import 'screens/renter/search_screen.dart';
import 'screens/renter/filter_screen.dart';
import 'screens/renter/apartment_list_screen.dart';
import 'screens/renter/apartment_detail_screen.dart';
import 'screens/renter/map_view_screen.dart';
import 'screens/renter/favorites_screen.dart';
import 'screens/renter/booking_request_screen.dart';
import 'screens/renter/my_bookings_screen.dart';
import 'screens/renter/write_review_screen.dart';
import 'screens/renter/renter_profile_screen.dart';
import 'screens/landlord/landlord_dashboard_screen.dart';
import 'screens/landlord/add_listing_screen.dart';
import 'screens/landlord/edit_listing_screen.dart';
import 'screens/landlord/my_listings_screen.dart';
import 'screens/landlord/booking_requests_screen.dart';
import 'screens/landlord/landlord_profile_screen.dart';
import 'screens/shared/settings_screen.dart';
import 'screens/shared/help_screen.dart';
import 'screens/shared/about_screen.dart';
import 'screens/shared/notifications_screen.dart';
import 'screens/shared/chat_screen.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const KejaniHub());
}

class KejaniHub extends StatelessWidget {
  const KejaniHub({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kejani Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      initialRoute: AppRoutes.splash,
      routes: {
        // Auth
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignupScreen(),
        AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),

        // Renter
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.search: (context) => const SearchScreen(),
        AppRoutes.filter: (context) => const FilterScreen(),
        AppRoutes.apartmentList: (context) => const ApartmentListScreen(),
        AppRoutes.apartmentDetail: (context) => const ApartmentDetailScreen(),
        AppRoutes.mapView: (context) => const MapViewScreen(),
        AppRoutes.favorites: (context) => const FavoritesScreen(),
        AppRoutes.bookingRequest: (context) => const BookingRequestScreen(),
        AppRoutes.myBookings: (context) => const MyBookingsScreen(),
        AppRoutes.writeReview: (context) => const WriteReviewScreen(),
        AppRoutes.renterProfile: (context) => const RenterProfileScreen(),

        // Landlord
        AppRoutes.landlordDashboard: (context) =>
            const LandlordDashboardScreen(),
        AppRoutes.addListing: (context) => const AddListingScreen(),
        AppRoutes.editListing: (context) => const EditListingScreen(),
        AppRoutes.myListings: (context) => const MyListingsScreen(),
        AppRoutes.bookingRequests: (context) => const BookingRequestsScreen(),
        AppRoutes.landlordProfile: (context) => const LandlordProfileScreen(),

        // Shared
        AppRoutes.settings: (context) => const SettingsScreen(),
        AppRoutes.help: (context) => const HelpScreen(),
        AppRoutes.about: (context) => const AboutScreen(),
        AppRoutes.notifications: (context) => const NotificationsScreen(),
        AppRoutes.chat: (context) => const ChatScreen(),
      },
    );
  }
}
