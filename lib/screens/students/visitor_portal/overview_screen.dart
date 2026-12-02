import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:oncampus_system/core/utilis/theme.dart';
import 'package:oncampus_system/screens/authentication/login.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  final Color lavender = const Color(0xFFC6B5D8);
  final Color backgroundColor = const Color(0xFFF5F0E6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 750;

          return SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFF1E4F5),
                    const Color(0xFFFFF8F0),
                    backgroundColor,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),

              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1550),

                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 15 : 35,
                      vertical: 20,
                    ),

                    child: Column(
                      children: [
                        // NAVBAR

                        navbar(isMobile),

                        const SizedBox(height: 45),

                        // HOME SECTION
                        if (isMobile)
                          Column(
                            children: [
                              welcomeSection(true),

                              const SizedBox(height: 30),

                              studentVisitorCards(context, true),
                            ],
                          )
                        else
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(flex: 5, child: welcomeSection(false)),

                              const SizedBox(width: 35),

                              Expanded(
                                flex: 5,
                                child: studentVisitorCards(context, false),
                              ),
                            ],
                          ),

                        const SizedBox(height: 45),

                        // ABOUT SECTION
                        aboutSection(isMobile),

                        const SizedBox(height: 25),

                        // FEATURES SECTION
                        bottomHighlights(isMobile),

                        const SizedBox(height: 25),

                        // CONTACT SECTION
                        contactSection(),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // NAVBAR

  Widget navbar(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 30,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.90),
        borderRadius: BorderRadius.circular(35),

        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: lavender.withOpacity(0.25),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: isMobile
          ? Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: AppColors.secondaryPurple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.school,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        'Smart Campus',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 5,
                  runSpacing: 5,
                  children: [
                    navButton('Home', true),
                    navButton('About', false),
                    navButton('Features', false),
                    navButton('Contact', false),
                  ],
                ),
              ],
            )
          : Row(
              children: [
                logo(),

                Container(
                  height: 48,
                  width: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  color: lavender,
                ),

                Text(
                  'Smart Campus',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                navButton('Home', true),
                navButton('About', false),
                navButton('Features', false),
                navButton('Contact', false),
              ],
            ),
    );
  }

  // LOGO

  Widget logo() {
    return Container(
      height: 53,
      width: 53,
      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          color: AppColors.secondaryPurple,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.school, color: Colors.white, size: 30),
      ),
    );
  }

  // NAVIGATION BUTTONS

  Widget navButton(String title, bool selected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),

      child: TextButton(
        onPressed: () {},

        style: TextButton.styleFrom(
          backgroundColor: selected
              ? AppColors.secondaryPurple
              : Colors.transparent,

          foregroundColor: selected ? Colors.white : AppColors.primaryPurple,

          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),

        child: Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // WELCOME SECTION

  Widget welcomeSection(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

          decoration: BoxDecoration(
            // ignore: deprecated_member_use
            color: lavender.withOpacity(0.40),
            borderRadius: BorderRadius.circular(28),
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(
                Icons.auto_awesome,
                size: 20,
                color: AppColors.secondaryPurple,
              ),

              const SizedBox(width: 10),

              Flexible(
                child: Text(
                  'AI-Powered Offline Campus Management',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        Text(
          'Welcome to\nSmart Campus',
          style: TextStyle(
            color: AppColors.primaryPurple,
            fontSize: isMobile ? 39 : 55,
            fontWeight: FontWeight.bold,
            height: 1.05,
          ),
        ),

        Container(
          margin: const EdgeInsets.only(top: 15, bottom: 18),

          height: 5,
          width: isMobile ? 200 : 340,

          decoration: BoxDecoration(
            color: lavender,
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        Text(
          'Your Campus, Smarter and Simpler.',
          style: TextStyle(
            color: AppColors.secondaryPurple,
            fontSize: isMobile ? 19 : 26,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'An advanced, offline-first campus management '
          'system designed to streamline academic operations, '
          'manage resources and provide smart access to '
          'campus services — all in one place.',

          style: TextStyle(
            fontSize: isMobile ? 14 : 17,
            height: 1.6,
            color: const Color(0xFF59445E),
          ),
        ),
      ],
    );
  }

  // STUDENT AND VISITOR CARDS

  Widget studentVisitorCards(BuildContext context, bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          userCard(
            context,
            Icons.school_rounded,
            "I'm a Student",
            'Access your dashboard, attendance, resources and more.',
            true,
          ),

          const SizedBox(height: 20),

          userCard(
            context,
            Icons.person_rounded,
            "I'm a Visitor",
            'Explore campus information, announcements and more.',
            false,
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Expanded(
          child: userCard(
            context,
            Icons.school_rounded,
            "I'm a Student",
            'Access your dashboard, attendance, resources and more.',
            true,
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: userCard(
            context,
            Icons.person_rounded,
            "I'm a Visitor",
            'Explore campus information, announcements and more.',
            false,
          ),
        ),
      ],
    );
  }

  // USER CARD

  Widget userCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    bool isStudent,
  ) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),

      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(25),

        border: Border.all(color: const Color(0xFFE4D8EC)),

        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: lavender.withOpacity(0.25),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            height: 155,
            width: double.infinity,

            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: lavender.withOpacity(0.20),
              borderRadius: BorderRadius.circular(22),
            ),

            child: Stack(
              alignment: Alignment.center,

              children: [
                CircleAvatar(
                  radius: 65,
                  // ignore: deprecated_member_use
                  backgroundColor: lavender.withOpacity(0.35),

                  child: Icon(icon, size: 85, color: AppColors.secondaryPurple),
                ),

                Positioned(
                  top: 12,
                  right: 18,

                  child: Icon(
                    isStudent ? Icons.auto_awesome : Icons.info_rounded,
                    size: 30,
                    color: AppColors.secondaryPurple,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          Text(
            title,
            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryPurple,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            description,
            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF59445E),
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {
                if (isStudent) {
                  Get.to(LoginScreen());
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => StudentLoginPage(),
                  //   ),
                  // );
                } else {
                  Get.toNamed('/chatscreen');
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) => VisitorLoginPage(),
                  //   ),
                  // );
                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: isStudent
                    ? AppColors.secondaryPurple
                    : Colors.white,

                foregroundColor: isStudent
                    ? Colors.white
                    : AppColors.secondaryPurple,

                side: BorderSide(color: AppColors.secondaryPurple),

                padding: const EdgeInsets.symmetric(vertical: 14),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),

              child: const Text(
                'Continue →',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ABOUT SECTION

  Widget aboutSection(bool isMobile) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(30),

        border: Border.all(color: const Color(0xFFE4D8EC)),

        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: lavender.withOpacity(0.20),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: isMobile
          ? Column(
              children: [aboutIcon(), const SizedBox(height: 18), aboutText()],
            )
          : Row(
              children: [
                Expanded(flex: 4, child: aboutIcon()),

                Container(
                  height: 150,
                  width: 1.5,
                  color: lavender,

                  margin: const EdgeInsets.symmetric(horizontal: 25),
                ),

                Expanded(flex: 6, child: aboutText()),
              ],
            ),
    );
  }

  // ABOUT ICON

  Widget aboutIcon() {
    return Container(
      height: 180,
      width: double.infinity,

      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: lavender.withOpacity(0.20),
        borderRadius: BorderRadius.circular(22),
      ),

      child: Icon(
        Icons.account_balance_rounded,
        size: 110,
        color: AppColors.secondaryPurple,
      ),
    );
  }

  // ABOUT TEXT

  Widget aboutText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 27,
              // ignore: deprecated_member_use
              backgroundColor: lavender.withOpacity(0.30),

              child: Icon(
                Icons.school,
                size: 30,
                color: AppColors.secondaryPurple,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                'About the Project',

                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryPurple,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 15),

        const Text(
          'Smart Campus is an intelligent campus management '
          'system designed to help students, faculty and staff '
          'manage academic and campus resources. It works offline, '
          'ensures secure access, and keeps your campus connected '
          '— even without internet.',

          style: TextStyle(fontSize: 15, height: 1.7, color: Color(0xFF59445E)),
        ),
      ],
    );
  }

  // BOTTOM HIGHLIGHTS

  Widget bottomHighlights(bool isMobile) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),

      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.80),
        borderRadius: BorderRadius.circular(35),
      ),

      child: isMobile
          ? Wrap(
              alignment: WrapAlignment.center,
              spacing: 22,
              runSpacing: 18,

              children: [
                highlight(Icons.verified_user, 'Secure & Reliable'),

                highlight(Icons.wifi_off, 'Works Offline'),

                highlight(Icons.account_balance, 'Smart Campus Experience'),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                highlight(Icons.verified_user, 'Secure & Reliable'),

                divider(),

                highlight(Icons.wifi_off, 'Works Offline'),

                divider(),

                highlight(Icons.account_balance, 'A Smarter Campus Experience'),
              ],
            ),
    );
  }

  // DIVIDER

  Widget divider() {
    return Container(height: 35, width: 1.5, color: lavender);
  }

  // HIGHLIGHT ITEM

  Widget highlight(IconData icon, String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,

      children: [
        Icon(icon, color: AppColors.secondaryPurple, size: 25),

        const SizedBox(width: 10),

        Text(
          title,

          style: TextStyle(
            color: AppColors.primaryPurple,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  // CONTACT SECTION

  Widget contactSection() {
    return Text(
      'Smart Campus | Your Campus, Smarter and Simpler.',
      textAlign: TextAlign.center,

      style: TextStyle(
        color: AppColors.secondaryPurple,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
