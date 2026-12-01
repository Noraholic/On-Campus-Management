import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:oncampus_system/core/utilis/theme.dart';
import 'package:oncampus_system/screens/routes/auth_middleware.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String correctEmail = 'admin@gmail.com';
  String correctStudentEmail = 'student@gmail.com';
  String correctManagementEmail = 'management@gmail.com';
  String correctPassword = '123456';

  bool showPassword = true;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {

        final bool isMobile = constraint.maxWidth < 500;
        final bool isDesktop = constraint.maxWidth >= 900;

        return Scaffold(
          backgroundColor: AppColors.white,

          body: SingleChildScrollView(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [

                  // image side part

                  if (!isMobile && isDesktop)
                    ImageWidget(),

                  // login side part

                  LoginWidget(
                    emailController: emailController,
                    passwordController: passwordController,
                    showPassword: showPassword,
                    correctEmail: correctEmail,
                    correctPassword: correctPassword,
                    correctStudentEmail: correctStudentEmail,
                    correctManagementEmail: correctManagementEmail,
                    onToggle: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class LoginWidget extends StatelessWidget {
  const LoginWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.showPassword,
    required this.correctEmail,
    required this.correctPassword,
    required this.correctStudentEmail,
    required this.correctManagementEmail,
    required this.onToggle
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool showPassword;
  final String correctEmail;
  final String correctPassword;
  final String correctStudentEmail;
  final String correctManagementEmail;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 5,
      child: Padding(
        padding: EdgeInsets.all(25),
         //padding: EdgeInsets.fromLTRB(25, 25, 25, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Center(
                child: Text(
                  'SMART CAMPUS',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

             SizedBox(height: 10),

              Center(
                child: Text(
                  'SECURE CAMPUS ACCESS',
                  style: TextStyle(
                    color: AppColors.iconGrey,
                    fontSize: 11,
                    letterSpacing: 2,
                  ),
                ),
              ),

              SizedBox(height: 35),

              Text(
                'Welcome back!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                'Please enter your details to access your campus account.',
                style: TextStyle(
                  color: AppColors.iconGrey,
                  fontSize: 13,
                ),
              ),
              SizedBox(height: 30),

              Text(
                'Email Address',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryPurple,
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  hintText: 'Enter your email address',
                  prefixIcon: Icon(Icons.email_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Password',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryPurple,
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: passwordController,
                obscureText: showPassword,

                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  prefixIcon: Icon(Icons.lock_outline),

                  suffixIcon: IconButton(
                    onPressed: onToggle,

                    icon: Icon(
                      showPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Align(
                alignment: Alignment.centerRight,

                child: TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Forgot Password',
                      'Please contact campus IT for assistance.',
                    );
                  },

                  child: Text('Forgot password?'),
                ),
              ),

              SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 48,

                child: ElevatedButton(
                  onPressed: () {

                    if (emailController.text == correctEmail &&
                        passwordController.text == correctPassword) {
                          AuthMiddleware.isLoggedIn = true;
                       Get.toNamed('/dashboard');

                    }
                    else if (emailController.text == correctStudentEmail &&
                        passwordController.text == correctPassword) {
                          AuthMiddleware.isLoggedIn = true;
                      Get.toNamed('/studentsdashboard');

                    }
                    else if (emailController.text == correctManagementEmail &&
                        passwordController.text == correctPassword) {
                          AuthMiddleware.isLoggedIn = true;
                      Get.toNamed('/managementdashboard');

                    }
                    else {

                      Get.snackbar(
                        'Login Failed',
                        'Invalid email or password.',
                      );
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    foregroundColor: AppColors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: AppColors.borderGrey,
                  borderRadius: BorderRadius.circular(8),
                ),

                child: Row(
                  children: [

                    Icon(
                      Icons.wifi,
                      color: AppColors.secondaryPurple,
                    ),

                    SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            'Campus LAN Connected',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            'You are connected to the campus network.',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.iconGrey,
                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              ),

              SizedBox(height: 25),

              Center(
                child: Text(
                  '\u24D8 Need help? Contact campus IT at extension 2200',
                  style: TextStyle(
                    color: AppColors.iconGrey,
                    fontSize: 11,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class ImageWidget extends StatelessWidget {
  const ImageWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 5,
      child: Container(
        width: double.infinity,

        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/collegePic.JPG'),
            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          padding: EdgeInsets.all(35),
           //padding: EdgeInsets.fromLTRB(25, 25, 25, 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryPurple.withValues(alpha: 0.65),
                AppColors.primaryPurple.withValues(alpha: 0.45),
              ],
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Container(
                height: 55,
                width: 55,

                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Center(
                  child: Text(
                    'N',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryPurple,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12),

              Text(
                'NEXOR',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'SMART CAMPUS',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 11,
                  letterSpacing: 3,
                ),
              ),

              SizedBox(height: 100),

              Icon(
                Icons.format_quote,
                color: AppColors.white,
                size: 45,
              ),

              SizedBox(height: 15),

              Text(
                'A caring campus, beautifully connected.',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Text(
                'Bringing students, teachers and campus services together in one secure and connected space.',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 14,
                ),
              ),

              SizedBox(height: 35),

              Row(
                children: [

                  CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: Text(
                      'EM',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: Text(
                      'DK',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  CircleAvatar(
                    backgroundColor: AppColors.white,
                    child: Text(
                      'SR',
                      style: TextStyle(
                        color: AppColors.primaryPurple,
                      ),
                    ),
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      'Designed for every learner and educator',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),

                ],
              ),

              SizedBox(height: 15),

              Text(
                'Secure • Private • Always available',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                ),
              ),

              SizedBox(height: 70),

              Text(
                'Government Graduate College for Women • Campus Network',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 11,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
