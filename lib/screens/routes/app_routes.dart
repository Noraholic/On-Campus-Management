import 'package:oncampus_system/screens/admins/admin_screens/classes_sections.dart';
import 'package:oncampus_system/screens/admins/admin_screens/dashboard.dart';
import 'package:oncampus_system/screens/authentication/login.dart';
import 'package:get/get.dart';
import 'package:oncampus_system/screens/routes/auth_middleware.dart';
import 'package:oncampus_system/screens/students/students_screen/student_dashboard.dart';
import 'package:oncampus_system/screens/faculty/faculty_screens/management_dashboard.dart';
import 'package:oncampus_system/screens/students/visitor_portal/ai_chat_screen.dart';
import 'package:oncampus_system/screens/students/visitor_portal/overview_screen.dart';

class AppRoutes {
  static const overviewpage = '/';
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const studentsdashboard = '/studentsdashboard';
  static const managementdashboard = '/managementdashboard';
  static const chatscreen = '/chatscreen';
  static const visitor = '/visitor';
  static const String classesSections = '/classesSections';

  static final pages = [
    GetPage(
      name: login,
      page: () => LoginScreen(),
      //middlewares: [AuthMiddleware()],
      //middlewares: AuthMiddleware()
    ),

    GetPage(
      name: dashboard,
      page: () => AdminDashboard(),
      middlewares: [AuthMiddleware()],
      //middlewares: AuthMiddleware()
    ),
    GetPage(
      name: studentsdashboard,
      page: () => StudentsDashboard(),
      middlewares: [AuthMiddleware()],
      //middlewares: AuthMiddleware()
    ),
    GetPage(
      name: managementdashboard, 
      page: () => ManagementDashboard()
      ),

    GetPage(
      name: overviewpage, 
      page: () => OverviewPage()
      ),

    GetPage(
      name: chatscreen, 
      page: () => ChatScreen()
      ),
      
    GetPage(
     name: managementdashboard,
     page: () =>  ManagementDashboard(),
     middlewares: [AuthMiddleware()],
   ),

   GetPage(
    name: classesSections,
    page: () => const ClassesSections(),
  )
  ];
}
