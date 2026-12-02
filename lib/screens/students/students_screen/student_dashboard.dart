import 'package:material_ui/material_ui.dart';
import 'package:oncampus_system/core/utilis/theme.dart';

class StudentsDashboard extends StatelessWidget {
  StudentsDashboard({super.key});

  final List<Map<String, dynamic>> students = [
    {
      'initials': 'AM',
      'name': 'Aarav Mehta',
      'email': 'aarav@northbridge.edu',
      'id': 'NX25-CS-041',
      'level': 'Year 3',
      'attendance': 94,
      'status': 'Active',
    },
    {
      'initials': 'MF',
      'name': 'Maya Fernandes',
      'email': 'maya@northbridge.edu',
      'id': 'NX25-DS-018',
      'level': 'Year 2',
      'attendance': 91,
      'status': 'Active',
    },
    {
      'initials': 'RK',
      'name': 'Rohan Kapoor',
      'email': 'rohan@northbridge.edu',
      'id': 'NX24-EE-112',
      'level': 'Year 4',
      'attendance': 86,
      'status': 'At risk',
    },
    {
      'initials': 'ZS',
      'name': 'Zoya Sheikh',
      'email': 'zoya@northbridge.edu',
      'id': 'NX26-BA-057',
      'level': 'Year 1',
      'attendance': 97,
      'status': 'Active',
    },
    {
      'initials': 'LC',
      'name': 'Liam Chen',
      'email': 'liam@northbridge.edu',
      'id': 'NX25-AR-009',
      'level': 'Year 3',
      'attendance': 89,
      'status': 'Active',
    },
    {
      'initials': 'AR',
      'name': 'Ananya Rao',
      'email': 'ananya@northbridge.edu',
      'id': 'NX24-CS-086',
      'level': 'Year 4',
      'attendance': 78,
      'status': 'Review',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;

        final bool isDesktop = screenWidth >= 1100;
        final bool isMobile = screenWidth < 600;
        final bool isTablet = screenWidth >= 600 && screenWidth < 1100;

        return Scaffold(
          backgroundColor: AppColors.white,

          // DRAWER
          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: AppColors.primaryPurple,
                  width: 245,
                  child: buildSidebar(),
                ),

          body: Row(
            children: [
              // DESKTOP SIDEBAR
              if (isDesktop) SizedBox(width: 245, child: buildSidebar()),

              Expanded(
                child: SafeArea(
                  child: Column(
                    children: [
                      // HEADER
                      buildHeader(context, isDesktop, isMobile),

                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // STAT CARDS
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    int columns = isMobile
                                        ? 2
                                        : isTablet
                                        ? 2
                                        : 4;

                                    double cardWidth =
                                        (constraints.maxWidth -
                                            ((columns - 1) * 10)) /
                                        columns;

                                    return Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: [
                                        SizedBox(
                                          width: cardWidth,
                                          child: statBox(
                                            Icons.school,
                                            'Enrolled students',
                                            '12,842',
                                          ),
                                        ),
                                        SizedBox(
                                          width: cardWidth,
                                          child: statBox(
                                            Icons.groups,
                                            'New this term',
                                            '1,186',
                                          ),
                                        ),
                                        SizedBox(
                                          width: cardWidth,
                                          child: statBox(
                                            Icons.emoji_events,
                                            'Graduating',
                                            '2,031',
                                          ),
                                        ),
                                        SizedBox(
                                          width: cardWidth,
                                          child: statBox(
                                            Icons.warning_amber_rounded,
                                            'Needs attention',
                                            '142',
                                            warning: true,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),

                              const SizedBox(height: 20),

                              // SEARCH BAR
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText:
                                        'Search by name, ID or program...',
                                    hintStyle: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.iconGrey,
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.search,
                                      color: AppColors.iconGrey,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 17,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                        color: AppColors.borderGrey,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: BorderSide(
                                        color: AppColors.borderGrey,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // FILTER AND ADD BUTTONS
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: isMobile
                                    ? Column(
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            child: OutlinedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(
                                                Icons.filter_list,
                                                size: 20,
                                              ),
                                              label: const Text('Filter'),
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor:
                                                    AppColors.primaryPurple,
                                                side: BorderSide(
                                                  color:
                                                      AppColors.primaryPurple,
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 15,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(13),
                                                ),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(height: 10),

                                          SizedBox(
                                            width: double.infinity,
                                            child: ElevatedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.add),
                                              label: const Text('Add Student'),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.primaryPurple,
                                                foregroundColor: Colors.white,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 15,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(13),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : Row(
                                        children: [
                                          Expanded(
                                            child: OutlinedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(
                                                Icons.filter_list,
                                                size: 20,
                                              ),
                                              label: const Text('Filter'),
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor:
                                                    AppColors.primaryPurple,
                                                side: BorderSide(
                                                  color:
                                                      AppColors.primaryPurple,
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 15,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(13),
                                                ),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(width: 12),

                                          Expanded(
                                            child: ElevatedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.add),
                                              label: const Text('Add Student'),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.primaryPurple,
                                                foregroundColor: Colors.white,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 15,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(13),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                              ),

                              const SizedBox(height: 22),

                              // STUDENT TABS
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    tabButton('All students (12,842)', true),
                                    tabButton('Active', false),
                                    tabButton('At risk', false),
                                    tabButton('Alumni', false),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 18),

                              // STUDENT TABLE - ALL SCREEN SIZES
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Container(
                                  width: 1250,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(15),
                                        decoration: BoxDecoration(
                                          color: AppColors.borderGrey,
                                          borderRadius:
                                              const BorderRadius.vertical(
                                                top: Radius.circular(14),
                                              ),
                                        ),
                                        child: const Row(
                                          children: [
                                            SizedBox(
                                              width: 250,
                                              child: Text(
                                                'STUDENT',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.textDark,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 150,
                                              child: Text(
                                                'STUDENT ID',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.textDark,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 150,
                                              child: Text(
                                                'LEVEL',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.textDark,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: Text(
                                                'ATTENDANCE',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.textDark,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 150,
                                              child: Text(
                                                'STATUS',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.textDark,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 100,
                                              child: Text('ACTIONS'),
                                            ),
                                          ],
                                        ),
                                      ),

                                      for (int i = 0; i < students.length; i++)
                                        studentRow(students[i]),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // PAGINATION
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (isMobile)
                                      const Text(
                                        'Showing 1–6 of 12,842 students',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: AppColors.iconGrey,
                                        ),
                                      ),

                                    if (isMobile) const SizedBox(height: 12),

                                    Row(
                                      children: [
                                        if (!isMobile)
                                          const Expanded(
                                            child: Text(
                                              'Showing 1–6 of 12,842 students',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: AppColors.iconGrey,
                                              ),
                                            ),
                                          ),

                                        Expanded(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: [
                                                pageButton('‹', false),
                                                pageButton('1', true),
                                                pageButton('2', false),
                                                pageButton('3', false),
                                                const Padding(
                                                  padding: EdgeInsets.all(8),
                                                  child: Text('...'),
                                                ),
                                                pageButton('2140', false),
                                                pageButton('›', false),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 25),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // SIDEBAR

  Widget buildSidebar() {
    return Container(
      color: AppColors.primaryPurple,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(22),
              child: Text(
                'NEXORA',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.dashboard, color: Colors.white),
                      title: const Text(
                        'Dashboard',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    ListTile(
                      leading: const Icon(Icons.people, color: Colors.white),
                      title: const Text(
                        'Students',
                        style: TextStyle(color: Colors.white),
                      ),
                      selected: true,
                    ),

                    ListTile(
                      leading: const Icon(Icons.person, color: Colors.white),
                      title: const Text(
                        'Faculty',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    ListTile(
                      leading: const Icon(Icons.apartment, color: Colors.white),
                      title: const Text(
                        'Rooms',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.calendar_month,
                        color: Colors.white,
                      ),
                      title: const Text(
                        'Attendance',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    ListTile(
                      leading: const Icon(Icons.campaign, color: Colors.white),
                      title: const Text(
                        'Announcements',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    const SizedBox(height: 15),

                    ListTile(
                      leading: const Icon(Icons.settings, color: Colors.white),
                      title: const Text(
                        'Settings',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(color: Colors.white24),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.white),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // HEADER

  Widget buildHeader(BuildContext context, bool isDesktop, bool isMobile) {
    return Container(
      height: isMobile ? 70 : 90,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 20),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(Icons.menu),
                  color: AppColors.primaryPurple,
                );
              },
            ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              'Student Management',
              style: TextStyle(
                fontSize: isMobile ? 17 : 23,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryPurple,
              ),
            ),
          ),

          if (!isMobile)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderGrey),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'اردو',
                style: TextStyle(color: AppColors.primaryPurple),
              ),
            ),

          const SizedBox(width: 12),

          const CircleAvatar(
            backgroundColor: AppColors.borderGrey,
            child: Icon(Icons.person, color: AppColors.primaryPurple),
          ),
        ],
      ),
    );
  }

  // STAT BOX

  Widget statBox(
    IconData icon,
    String title,
    String number, {
    bool warning = false,
  }) {
    return Container(
      height: 115,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGrey),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 34,
            color: warning ? Colors.orange : AppColors.secondaryPurple,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  number,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: warning ? Colors.orange : AppColors.secondaryPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB BUTTON

  Widget tabButton(String title, bool selected) {
    return Container(
      margin: const EdgeInsets.only(left: 12),
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
      decoration: BoxDecoration(
        color: selected ? AppColors.primaryPurple : AppColors.borderGrey,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.secondaryPurple,
        ),
      ),
    );
  }

  // STUDENT ROW - DESKTOP AND TABLET

  Widget studentRow(Map<String, dynamic> student) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderGrey)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 250,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.borderGrey,
                  child: Text(
                    student['initials'],
                    style: const TextStyle(
                      color: AppColors.primaryPurple,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),

                      Text(
                        student['email'],
                        style: const TextStyle(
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

          SizedBox(
            width: 150,
            child: Text(
              student['id'],
              style: const TextStyle(color: AppColors.textDark),
            ),
          ),

          SizedBox(
            width: 150,
            child: Text(
              student['level'],
              style: const TextStyle(color: AppColors.textDark),
            ),
          ),

          SizedBox(
            width: 250,
            child: Row(
              children: [
                Text(
                  '${student['attendance']}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: LinearProgressIndicator(
                    value: (student['attendance'] as int) / 100,
                    color: AppColors.primaryPurple,
                    backgroundColor: AppColors.borderGrey,
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: 150,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: student['status'] == 'Active'
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  student['status'],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: student['status'] == 'Active'
                        ? Colors.green.shade800
                        : Colors.deepOrange,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(
            width: 50,
            child: Icon(Icons.more_vert, color: AppColors.primaryPurple),
          ),
        ],
      ),
    );
  }

  // MOBILE STUDENT CARD

  Widget mobileStudentCard(Map<String, dynamic> student) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderGrey),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.borderGrey,
                child: Text(
                  student['initials'],
                  style: const TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),

                    Text(
                      student['email'],
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.iconGrey,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(Icons.more_vert, color: AppColors.primaryPurple),
            ],
          ),

          const Divider(height: 25),

          Text(
            'Student ID: ${student['id']}',
            style: const TextStyle(color: AppColors.textDark, fontSize: 13),
          ),

          const SizedBox(height: 8),

          Text(
            'Level: ${student['level']}',
            style: const TextStyle(color: AppColors.textDark, fontSize: 13),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Text(
                'Attendance: ${student['attendance']}%',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: AppColors.textDark,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: LinearProgressIndicator(
                  value: (student['attendance'] as int) / 100,
                  color: AppColors.primaryPurple,
                  backgroundColor: AppColors.borderGrey,
                  minHeight: 7,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: student['status'] == 'Active'
                  ? Colors.green.shade50
                  : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              student['status'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: student['status'] == 'Active'
                    ? Colors.green.shade800
                    : Colors.deepOrange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PAGE BUTTON

  Widget pageButton(String number, bool selected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppColors.primaryPurple : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Text(
        number,
        style: TextStyle(color: selected ? Colors.white : AppColors.textDark),
      ),
    );
  }
}
