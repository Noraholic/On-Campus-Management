import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oncampus_system/core/utilis/theme.dart';
import 'package:oncampus_system/screens/admins/admin_screens/classes_sections.dart';
import 'package:oncampus_system/screens/admins/teacher_data.dart';
import 'package:oncampus_system/screens/routes/app_routes.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {

        final bool isMobile = constraint.maxWidth < 500;
        final bool isDesktop = constraint.maxWidth >= 900;

        final double contentWidth =
            (constraint.maxWidth - (isDesktop ? 230 : 0) - 50)
                .clamp(1.0, double.infinity)
                .toDouble();

        final double statCardWidth =
            (contentWidth - (isDesktop ? 36 : 12)) /
            (isDesktop ? 4 : 2);

        Widget sideBar() {
          return Container(
            width: 230,
            height: double.infinity,
            color: AppColors.primaryPurple,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),

                  Center(
                    child: Icon(
                      Icons.school,
                      color: AppColors.white,
                      size: 45,
                    ),
                  ),

                  SizedBox(height: 10),

                  Center(
                    child: Text(
                      'NEXORA',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Center(
                    child: Text(
                      'Smart Campus',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  SizedBox(height: 35),

                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 12),
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryPurple,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.home, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Dashboard',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 12),

                  InkWell(
                    onTap: () {
                      Get.to(() => const TeachersScreen());
                    },

                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Icon(Icons.people, color: AppColors.white),
                          SizedBox(width: 15),
                          Text(
                            'Teachers',
                            style: TextStyle(color: AppColors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Padding(
                  //   padding: EdgeInsets.all(14),
                  //   child: Row(
                  //     children: [
                  //       Icon(Icons.people, color: AppColors.white),
                  //       SizedBox(width: 15),
                  //       Text(
                  //         'Teachers',
                  //         style: TextStyle(color: AppColors.white),
                  //       ),
                  //     ],
                  //   ),
                  // ),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.groups, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Students',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.account_balance, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Departments',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.classesSections);
                    },
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Icon(Icons.grid_view, color: AppColors.white),
                          SizedBox(width: 15),
                          Text(
                            'Classes & Sections',
                            style: TextStyle(color: AppColors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.calendar_month, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Attendance',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.bar_chart, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Reports',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.settings, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Settings',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15),

                  Divider(color: AppColors.white),

                  Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.logout, color: AppColors.white),
                        SizedBox(width: 15),
                        Text(
                          'Logout',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          appBar: isDesktop
              ? null
              : AppBar(
                  backgroundColor: AppColors.primaryPurple,
                  foregroundColor: AppColors.white,
                  title: Text('NEXORA'),
                ),

          drawer: isDesktop
              ? null
              : Drawer(
                  child: sideBar(),
                ),

          body: Row(
            children: [

              if (isDesktop)
                sideBar(),

              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            children: [

                              Expanded(
                                child: SizedBox(
                                  height: 45,
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'Search here...',
                                      prefixIcon: Icon(
                                        Icons.search,
                                        color: AppColors.primaryPurple,
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(width: 12),

                              Row(
                                children: [
                                  Icon(
                                    Icons.notifications_none,
                                    color: AppColors.primaryPurple,
                                    size: 27,
                                  ),

                                  SizedBox(width: 12),

                                  Icon(
                                    Icons.account_circle,
                                    color: AppColors.primaryPurple,
                                    size: 30,
                                  ),

                                  if (!isMobile) ...[
                                    SizedBox(width: 8),

                                    Text(
                                      'Admin',
                                      style: TextStyle(
                                        color: AppColors.primaryPurple,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    Icon(Icons.keyboard_arrow_down),
                                  ],
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 30),

                          Text(
                            'Welcome Back, Admin!',
                            style: TextStyle(
                              color: AppColors.primaryPurple,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Here's what's happening in your campus today.",
                            style: TextStyle(
                              color: AppColors.iconGrey,
                              fontSize: 15,
                            ),
                          ),

                          SizedBox(height: 25),
                          
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [

                              SizedBox(
                                width: statCardWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.groups,
                                        color: AppColors.secondaryPurple,
                                        size: 35,
                                      ),
                                      SizedBox(height: 8),

                                      Text(
                                        '125',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        'Total Students',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.iconGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                width: statCardWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.person_add,
                                        color: AppColors.secondaryPurple,
                                        size: 35,
                                      ),
                                      SizedBox(height: 8),

                                      Text(
                                        '24',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        'Total Teachers',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.iconGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                width: statCardWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.account_balance,
                                        color: AppColors.secondaryPurple,
                                        size: 35,
                                      ),
                                      SizedBox(height: 8),

                                      Text(
                                        '8',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        'Departments',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.iconGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                width: statCardWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        Icons.calendar_month,
                                        color: AppColors.secondaryPurple,
                                        size: 35,
                                      ),
                                      SizedBox(height: 8),

                                      Text(
                                        '98%',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 23,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        'Attendance Rate',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: AppColors.iconGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 25),
                          
                           Wrap(
                            spacing: 15,
                            runSpacing: 15,
                            children: [

                              SizedBox(
                                width: isDesktop
                                    ? (contentWidth - 15) * 5 / 9
                                    : contentWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        'Quick Actions',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      SizedBox(height: 15),

                                      Row(
                                        children: [

                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primaryPurple,
                                                foregroundColor: AppColors.white,
                                                padding: EdgeInsets.all(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(Icons.person_add),
                                                  Text('Add Teacher'),
                                                ],
                                              ),
                                            ),
                                          ),

                                          SizedBox(width: 10),

                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primaryPurple,
                                                foregroundColor: AppColors.white,
                                                padding: EdgeInsets.all(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(Icons.people),
                                                  Text('Total Teachers'),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 10),

                                      Row(
                                        children: [

                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primaryPurple,
                                                foregroundColor: AppColors.white,
                                                padding: EdgeInsets.all(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(Icons.grid_view),
                                                  Text('Manage Classes'),
                                                ],
                                              ),
                                            ),
                                          ),

                                          SizedBox(width: 10),

                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primaryPurple,
                                                foregroundColor: AppColors.white,
                                                padding: EdgeInsets.all(15),
                                              ),
                                              child: Column(
                                                children: [
                                                  Icon(Icons.bar_chart),
                                                  Text('Reports'),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                width: isDesktop
                                    ? (contentWidth - 15) * 4 / 9
                                    : contentWidth,
                                child: Container(
                                  height: 235,
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryPurple,
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      Text(
                                        'NEXORA',
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Text(
                                        'Smart Campus',
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      SizedBox(height: 15),

                                      Text(
                                        'Building a smarter and more '
                                        'connected campus.',
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontSize: 14,
                                        ),
                                      ),

                                      SizedBox(height: 15),

                                      Text(
                                        'Explore More  →',
                                        style: TextStyle(
                                          color: AppColors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 25),
                          
                          Wrap(
                            spacing: 15,
                            runSpacing: 15,
                            children: [

                              SizedBox(
                                width: isDesktop
                                    ? (contentWidth - 15) / 2
                                    : contentWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        'Recent Activity',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 19,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Divider(),

                                      ListTile(
                                        leading: Icon(
                                          Icons.person_add,
                                          color: AppColors.secondaryPurple,
                                        ),
                                        title: Text(
                                          'New teacher added: Sara Khan',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        subtitle: Text('2 hours ago'),
                                      ),

                                      Divider(),

                                      ListTile(
                                        leading: Icon(
                                          Icons.groups,
                                          color: AppColors.secondaryPurple,
                                        ),
                                        title: Text(
                                          'New student registered: Ahmed Raza',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        subtitle: Text('3 hours ago'),
                                      ),

                                      Divider(),

                                      ListTile(
                                        leading: Icon(
                                          Icons.calendar_month,
                                          color: AppColors.secondaryPurple,
                                        ),
                                        title: Text(
                                          'Attendance updated for Class 10-A',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        subtitle: Text('5 hours ago'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(
                                width: isDesktop
                                    ? (contentWidth - 15) / 2
                                    : contentWidth,
                                child: Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.borderGrey,
                                    ),
                                  ),

                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        'Upcoming Events',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontSize: 19,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      Divider(),

                                      ListTile(
                                        leading: Text(
                                          '25\nNov',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColors.secondaryPurple,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        title: Text(
                                          'Parent Teacher Meeting',
                                          style: TextStyle(fontSize: 13),
                                        ),

                                        subtitle: Text(
                                          '10:00 AM - 12:00 PM',
                                        ),
                                      ),

                                      Divider(),

                                      ListTile(
                                        leading: Text(
                                          '28\nNov',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: AppColors.secondaryPurple,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        title: Text(
                                          'Mid Term Exams',
                                          style: TextStyle(fontSize: 13),
                                        ),

                                        subtitle: Text('All Day'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
