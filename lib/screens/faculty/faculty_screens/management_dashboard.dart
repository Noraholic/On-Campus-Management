// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:oncampus_system/core/utilis/theme.dart';
import 'package:oncampus_system/screens/faculty/faculty_screens/teacher_study_materials.dart';
import 'package:oncampus_system/screens/faculty/faculty_screens/knowledge_base.dart';

class ManagementDashboard extends StatefulWidget {
  const ManagementDashboard({super.key});

  @override
  State<ManagementDashboard> createState() =>
      _ManagementDashboardState();
}

class _ManagementDashboardState extends State<ManagementDashboard> {
  int selectedIndex = 0;
  int materialsCount = 0;

  final Color primaryPurple = AppColors.primaryPurple;
  final Color secondaryPurple = AppColors.secondaryPurple;
  final Color backgroundColor = const Color(0xFFFAF8FB);

  final List<Map<String, dynamic>> menuItems = [
    {
      'title': 'Dashboard',
      'icon': Icons.dashboard_outlined,
    },
    {
      'title': 'Teacher Study Materials',
      'icon': Icons.menu_book_outlined,
    },
    {
      'title': 'Teacher Knowledge Base',
      'icon': Icons.auto_awesome_outlined,
    },
  ];

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth >= 950;

        return Scaffold(
          backgroundColor: backgroundColor,
          drawer: isDesktop ? null : buildDrawer(),
          body: Row(
            children: [
              if (isDesktop) buildSidebar(),

              Expanded(
                child: Column(
                  children: [
                    buildHeader(isDesktop),

                    Expanded(
                      child: IndexedStack(
                        index: selectedIndex,
                        children: [
                          buildDashboard(),

                          TeacherStudyMaterialsPage(
                            onMaterialsChanged: (count) {
                              setState(() {
                                materialsCount = count;
                              });
                            },
                          ),

                          const KnowledgeBasePage(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Side bar

  Widget buildSidebar() {
    return Container(
      width: 255,
      color: primaryPurple,
      child: Column(
        children: [
          const SizedBox(height: 30),

          // LOGO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              children: [
                Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.school_outlined,
                    color: Colors.white,
                    size: 25,
                  ),
                ),

                const SizedBox(width: 12),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NEXORA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),

                    Text(
                      'SMART CAMPUS',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        letterSpacing: 1.7,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 45),

          // MENU HEADING
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'MAIN MENU',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // MENU ITEMS
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                return sidebarItem(index);
              },
            ),
          ),

          // PROFILE SECTION
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.08),
              ),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 19,
                  backgroundColor: Colors.white24,
                  child: Icon(
                    Icons.person_outline,
                    color: Colors.white,
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Management',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),

                      SizedBox(height: 3),

                      Text(
                        'Faculty Panel',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.more_vert,
                  color: Colors.white70,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Sidebar item

  Widget sidebarItem(int index) {
    final bool isSelected = selectedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white.withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(11),
          onTap: () {
            changePage(index);

            // Close drawer on mobile.
            Scaffold.maybeOf(context)?.closeDrawer();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 14,
            ),
            child: Row(
              children: [
                Icon(
                  menuItems[index]['icon'],
                  color: isSelected
                      ? Colors.white
                      : Colors.white70,
                  size: 20,
                ),

                const SizedBox(width: 13),

                Expanded(
                  child: Text(
                    menuItems[index]['title'],
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : Colors.white70,
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),

                if (isSelected)
                  const Icon(
                    Icons.circle,
                    color: Colors.white,
                    size: 7,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Drawer

  Widget buildDrawer() {
    return Drawer(
      backgroundColor: primaryPurple,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 25),

            const Text(
              'NEXORA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemBuilder: (context, index) {
                  return sidebarItem(index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header

  Widget buildHeader(bool isDesktop) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFECE7EE),
          ),
        ),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: primaryPurple,
                  ),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menuItems[selectedIndex]['title'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF29252B),
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'NEXORA / Faculty Management',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF938995),
                  ),
                ),
              ],
            ),
          ),

          // NOTIFICATION
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFF713B68),
              size: 21,
            ),
          ),

          const SizedBox(width: 16),

          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFFEDE4ED),
            child: Icon(
              Icons.person_outline,
              color: Color(0xFF482541),
            ),
          ),
        ],
      ),
    );
  }

  // Dashboard

  Widget buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // WELCOME BANNER
          buildWelcomeBanner(),

          const SizedBox(height: 28),

          // SECTION HEADING
          const Text(
            'Dashboard Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29252B),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Monitor your faculty activities and academic resources.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF827984),
            ),
          ),

          const SizedBox(height: 20),

          // OVERVIEW CARDS
          LayoutBuilder(
            builder: (context, constraints) {
              int columns;

              if (constraints.maxWidth > 1000) {
                columns = 4;
              } else if (constraints.maxWidth > 550) {
                columns = 2;
              } else {
                columns = 1;
              }

              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                // Increased card height to prevent overflow.
                mainAxisExtent: 135,

                children: [
                  overviewCard(
                    'Total Faculty',
                    '24',
                    Icons.people_outline,
                    const Color(0xFFEDE4ED),
                    'Registered faculty members',
                  ),

                  overviewCard(
                    'Study Materials',
                    '$materialsCount',
                    Icons.menu_book_outlined,
                    const Color(0xFFE3F3F0),
                    'Uploaded documents',
                  ),

                  overviewCard(
                    'Knowledge Documents',
                    '0',
                    Icons.folder_copy_outlined,
                    const Color(0xFFFFF2DA),
                    'Documents indexed for AI',
                  ),

                  overviewCard(
                    'AI Assistant',
                    '1',
                    Icons.auto_awesome_outlined,
                    const Color(0xFFE6EDFA),
                    'NEXORA AI workspace',
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 30),

          // AI SECTION
          buildAISection(),

          const SizedBox(height: 28),

          // QUICK ACCESS
          const Text(
            'Quick Access',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29252B),
            ),
          ),

          const SizedBox(height: 15),

          LayoutBuilder(
            builder: (context, constraints) {
              final bool smallScreen = constraints.maxWidth < 600;

              if (smallScreen) {
                return Column(
                  children: [
                    quickAccessCard(
                      title: 'Study Materials',
                      description: 'Upload and manage academic documents.',
                      icon: Icons.menu_book_outlined,
                      color: const Color(0xFF713B68),
                      onTap: () => changePage(1),
                    ),

                    const SizedBox(height: 15),

                    quickAccessCard(
                      title: 'Knowledge Base',
                      description: 'Ask questions using NEXORA AI.',
                      icon: Icons.auto_awesome_outlined,
                      color: const Color(0xFF287D78),
                      onTap: () => changePage(2),
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(
                    child: quickAccessCard(
                      title: 'Study Materials',
                      description: 'Upload and manage academic documents.',
                      icon: Icons.menu_book_outlined,
                      color: const Color(0xFF713B68),
                      onTap: () => changePage(1),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: quickAccessCard(
                      title: 'Knowledge Base',
                      description: 'Ask questions using NEXORA AI.',
                      icon: Icons.auto_awesome_outlined,
                      color: const Color(0xFF287D78),
                      onTap: () => changePage(2),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 28),

          // BOTTOM INFORMATION
          buildInformationCard(),
        ],
      ),
    );
  }

  // Welcome

  Widget buildWelcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(27),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            primaryPurple,
            secondaryPurple,
            const Color(0xFF93628B),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool smallScreen = constraints.maxWidth < 500;

          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'FACULTY MANAGEMENT PANEL',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Welcome to NEXORA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 9),

                    const Text(
                      'Your centralized workspace for academic '
                      'resources, study materials and AI-powered '
                      'college assistance.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => changePage(2),
                          icon: const Icon(
                            Icons.auto_awesome,
                            size: 17,
                          ),
                          label: const Text('Open NEXORA AI'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: primaryPurple,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 13,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                        ),

                        OutlinedButton.icon(
                          onPressed: () => changePage(1),
                          icon: const Icon(
                            Icons.upload_file_outlined,
                            size: 17,
                          ),
                          label: const Text('Study Materials'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(
                              color: Colors.white60,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 13,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (!smallScreen) ...[
                const SizedBox(width: 15),

                Container(
                  height: 115,
                  width: 115,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 65,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  // Overview Card

  Widget overviewCard(
    String title,
    String value,
    IconData icon,
    Color iconBackground,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFECE7EE),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF77707B),
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: primaryPurple,
                  size: 20,
                ),
              ),
            ],
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29252B),
            ),
          ),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF99909C),
            ),
          ),
        ],
      ),
    );
  }

  // AI section

  Widget buildAISection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFECE7EE),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool smallScreen = constraints.maxWidth < 600;

          return Flex(
            direction: smallScreen ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryPurple,
                      secondaryPurple,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 33,
                ),
              ),

              SizedBox(
                width: smallScreen ? 0 : 18,
                height: smallScreen ? 15 : 0,
              ),

              if (smallScreen)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Meet NEXORA AI',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF29252B),
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Your AI-powered college knowledge assistant. '
                      'Ask questions about academic documents, '
                      'college policies and study resources.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.6,
                        color: Color(0xFF817783),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        aiFeatureChip(
                          Icons.description_outlined,
                          'Document Based',
                        ),

                        aiFeatureChip(
                          Icons.school_outlined,
                          'College Focused',
                        ),

                        aiFeatureChip(
                          Icons.chat_outlined,
                          'AI Chat',
                        ),
                      ],
                    ),
                  ],
                )
              else
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Meet NEXORA AI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF29252B),
                        ),
                      ),

                      const SizedBox(height: 7),

                      const Text(
                        'Your AI-powered college knowledge assistant. '
                        'Ask questions about academic documents, '
                        'college policies and study resources.',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.6,
                          color: Color(0xFF817783),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          aiFeatureChip(
                            Icons.description_outlined,
                            'Document Based',
                          ),

                          aiFeatureChip(
                            Icons.school_outlined,
                            'College Focused',
                          ),

                          aiFeatureChip(
                            Icons.chat_outlined,
                            'AI Chat',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              SizedBox(
                width: smallScreen ? 0 : 20,
                height: smallScreen ? 18 : 0,
              ),

              ElevatedButton.icon(
                onPressed: () => changePage(2),
                icon: const Icon(
                  Icons.arrow_forward,
                  size: 17,
                ),
                label: const Text('Open AI'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 19,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget aiFeatureChip(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0F6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: secondaryPurple,
            size: 14,
          ),

          const SizedBox(width: 6),

          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF66536A),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Quick Access Card

  Widget quickAccessCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFECE7EE),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: color.withOpacity(0.10),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                icon,
                color: color,
                size: 23,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29252B),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              description,
              style: const TextStyle(
                fontSize: 11,
                height: 1.5,
                color: Color(0xFF89808B),
              ),
            ),

            const SizedBox(height: 13),

            Row(
              children: [
                Text(
                  'Open Section',
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(width: 5),

                Icon(
                  Icons.arrow_forward,
                  color: color,
                  size: 14,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Information Card

  Widget buildInformationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EAF2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: Color(0xFF713B68),
            size: 21,
          ),

          SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NEXORA Faculty Workspace',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF482541),
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'Access your academic resources and use the '
                  'AI knowledge assistant from one centralized '
                  'faculty workspace.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.6,
                    color: Color(0xFF756879),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}