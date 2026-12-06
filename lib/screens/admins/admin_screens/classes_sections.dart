import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:oncampus_system/core/utilis/theme.dart';
import 'package:oncampus_system/screens/admins/teacher_data.dart';

class ClassesSections extends StatefulWidget {
  const ClassesSections({super.key});

  @override
  State<ClassesSections> createState() => _ClassesSectionsState();
}

class _ClassesSectionsState extends State<ClassesSections> {
  String selectedProgram = "Bachelor's";
  String selectedSubject = 'Islamic Studies';
  String selectedSemester = 'Semester 1';

  int editingIndex = -1;

  TextEditingController searchController = TextEditingController();

  List<String> subjects = [
    'Islamic Studies',
    'Urdu',
    'English',
    'IT',
    'Zoology',
    'Botany',
  ];

  List<String> semesters = [
    'Semester 1',
    'Semester 2',
    'Semester 3',
    'Semester 4',
    'Semester 5',
    'Semester 6',
    'Semester 7',
    'Semester 8',
  ];

  List<Map<String, String>> records = [];

  void addRecord() {
    if (editingIndex == -1) {
      setState(() {
        records.add({
          'program': selectedProgram,
          'subject': selectedSubject,
          'semester': selectedSemester,
        });
      });

      Get.snackbar(
        'Success',
        'Record added successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      setState(() {
        records[editingIndex] = {
          'program': selectedProgram,
          'subject': selectedSubject,
          'semester': selectedSemester,
        };

        editingIndex = -1;
      });

      Get.snackbar(
        'Success',
        'Record updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    setState(() {
      selectedProgram = "Bachelor's";
      selectedSubject = 'Islamic Studies';
      selectedSemester = 'Semester 1';
    });
  }

  void editRecord(int index) {
    setState(() {
      selectedProgram = records[index]['program']!;
      selectedSubject = records[index]['subject']!;
      selectedSemester = records[index]['semester']!;
      editingIndex = index;
    });
  }

  void deleteRecord(int index) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Record'),
        content: const Text(
          'Are you sure you want to delete this record?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                records.removeAt(index);

                if (editingIndex == index) {
                  editingIndex = -1;
                } else if (editingIndex > index) {
                  editingIndex--;
                }
              });

              Get.back();

              Get.snackbar(
                'Deleted',
                'Record deleted successfully',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget sideBar() {
    return Container(
      width: 230,
      height: double.infinity,
      color: AppColors.primaryPurple,
      padding: const EdgeInsets.all(18),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            
            const Center(
              child: Icon(
                Icons.school,
                color: AppColors.white,
                size: 45,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'NEXORA',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              'Smart Campus',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: 35),

            menuItem(
              'Dashboard',
              Icons.dashboard_outlined,
              false,
              () {
                Get.back();
              },
            ),

            menuItem(
              'Teacher Data',
              Icons.person_outline,
              false,
              () {
                Get.to(() => const TeachersScreen());
              },
            ),

            menuItem(
              'Students',
              Icons.people_outline,
              false,
              () {
                Get.to(
                  () => const BasicClassesPage(title: 'Students'),
                );
              },
            ),

            menuItem(
              'Departments',
              Icons.apartment,
              false,
              () {
                Get.to(
                  () => const BasicClassesPage(title: 'Departments'),
                );
              },
            ),

            menuItem(
              'Classes & Sections',
              Icons.menu_book_outlined,
              true,
              () {},
            ),

            menuItem(
              'Settings',
              Icons.settings_outlined,
              false,
              () {
                Get.to(
                  () => const BasicClassesPage(title: 'Settings'),
                );
              },
            ),

            const SizedBox(height: 25),

            const Divider(color: AppColors.white),

            const SizedBox(height: 10),

            menuItem(
              'Logout',
              Icons.logout,
              false,
              () {
                Get.snackbar(
                  'Logout',
                  'Contact campus administrator',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget menuItem(
    String title,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 13,
        ),
        margin: const EdgeInsets.only(bottom: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.secondaryPurple
              : AppColors.primaryPurple,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: AppColors.white,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainContent(bool isDesktop) {
    return Container(
      color: AppColors.background,
      padding: EdgeInsets.all(isDesktop ? 22 : 14),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Classes & Sections',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryPurple,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Manage academic programs, subjects and semesters',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.iconGrey,
              ),
            ),

            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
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
                    editingIndex == -1
                        ? 'Add New Record'
                        : 'Edit Record',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryPurple,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Degree / Program',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      border: Border.all(
                        color: AppColors.borderGrey,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Bachelor's",
                            style: TextStyle(
                              color: AppColors.primaryPurple,
                              fontSize: 14,
                            ),
                          ),
                        ),

                        Icon(
                          Icons.school_outlined,
                          color: AppColors.secondaryPurple,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Subject',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    initialValue: selectedSubject,
                    isExpanded: true,
                    dropdownColor: AppColors.white,
                    menuMaxHeight: 250,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.primaryPurple,
                    ),
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: const BorderSide(
                          color: AppColors.borderGrey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: const BorderSide(
                          color: AppColors.primaryPurple,
                          width: 1.5,
                        ),
                      ),
                    ),
                    items: subjects.map((subject) {
                      return DropdownMenuItem(
                        value: subject,
                        child: Text(subject),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedSubject = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Semester',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    initialValue: selectedSemester,
                    isExpanded: true,
                    dropdownColor: AppColors.white,
                    menuMaxHeight: 250,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.primaryPurple,
                    ),
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: const BorderSide(
                          color: AppColors.borderGrey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: const BorderSide(
                          color: AppColors.primaryPurple,
                          width: 1.5,
                        ),
                      ),
                    ),
                    items: semesters.map((semester) {
                      return DropdownMenuItem(
                        value: semester,
                        child: Text(semester),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedSemester = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: addRecord,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryPurple,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        editingIndex == -1
                            ? 'Add Record'
                            : 'Update Record',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  if (editingIndex != -1) ...[
                    const SizedBox(height: 8),

                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            editingIndex = -1;
                            selectedProgram = "Bachelor's";
                            selectedSubject = 'Islamic Studies';
                            selectedSemester = 'Semester 1';
                          });
                        },
                        child: const Text(
                          'Cancel Editing',
                          style: TextStyle(
                            color: AppColors.primaryPurple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 22),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Added Records',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryPurple,
                    ),
                  ),
                ),

                Text(
                  '${records.length} Records',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.iconGrey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Search by subject or semester...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.primaryPurple,
                ),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.borderGrey,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.borderGrey,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.borderGrey,
                ),
              ),
              child: records.isEmpty
                  ? const Center(
                      child: Text(
                        'No records added yet',
                        style: TextStyle(
                          color: AppColors.iconGrey,
                          fontSize: 14,
                        ),
                      ),
                    )
                  : Builder(
                      builder: (context) {
                        final filteredRecords =
                            records.asMap().entries.where((entry) {
                          final subject = entry.value['subject']!
                              .toLowerCase();

                          final semester = entry.value['semester']!
                              .toLowerCase();

                          final search =
                              searchController.text.toLowerCase();

                          return subject.contains(search) ||
                              semester.contains(search);
                        }).toList();

                        if (filteredRecords.isEmpty) {
                          return const Center(
                            child: Text(
                              'No matching records found',
                              style: TextStyle(
                                color: AppColors.iconGrey,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: filteredRecords.length,
                          itemBuilder: (context, index) {
                            final record =
                                filteredRecords[index].value;

                            final originalIndex =
                                filteredRecords[index].key;

                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: AppColors.borderGrey,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.menu_book_outlined,
                                    color: AppColors.primaryPurple,
                                    size: 23,
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          record['subject']!,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textDark,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          "${record['program']} • ${record['semester']}",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.iconGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      editRecord(originalIndex);
                                    },
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      color: AppColors.primaryPurple,
                                      size: 20,
                                    ),
                                    tooltip: 'Edit',
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      deleteRecord(originalIndex);
                                    },
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                      size: 20,
                                    ),
                                    tooltip: 'Delete',
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth >= 900;

        return Scaffold(
          backgroundColor: AppColors.background,

          appBar: isDesktop
              ? null
              : AppBar(
                  backgroundColor: AppColors.background,
                  foregroundColor: AppColors.primaryPurple,
                  title: const Text('Classes & Sections'),
                  elevation: 0,
                ),

          drawer: isDesktop
              ? null
              : Drawer(
                  width: 230,
                  child: sideBar(),
                ),

          body: Row(
            children: [
              if (isDesktop) sideBar(),

              Expanded(
                child: mainContent(isDesktop),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}

class BasicClassesPage extends StatelessWidget {
  final String title;

  const BasicClassesPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.white,
      ),
      body: Center(
        child: Text(
          '$title Screen',
          style: const TextStyle(
            color: AppColors.primaryPurple,
          ),
        ),
      ),
    );
  }
}
