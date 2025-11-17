// routes/app_routes.dart
class AppRoutes {
  // Auth Routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';

  // Renter Routes
  static const String home = '/home';
  static const String search = '/search';
  static const String filter = '/filter';
  static const String apartmentList = '/apartment-list';
  static const String apartmentDetail = '/apartment-detail';
  static const String mapView = '/map-view';
  static const String favorites = '/favorites';
  static const String bookingRequest = '/booking-request';
  static const String myBookings = '/my-bookings';
  static const String writeReview = '/write-review';
  static const String renterProfile = '/renter-profile';

  // Landlord Routes
  static const String landlordDashboard = '/landlord-dashboard';
  static const String addListing = '/add-listing';
  static const String editListing = '/edit-listing';
  static const String myListings = '/my-listings';
  static const String bookingRequests = '/booking-requests';
  static const String landlordProfile = '/landlord-profile';

  // Shared Routes
  static const String settings = '/settings';
  static const String help = '/help';
  static const String about = '/about';
  static const String notifications = '/notifications';
  static const String chat = '/chat';
}
