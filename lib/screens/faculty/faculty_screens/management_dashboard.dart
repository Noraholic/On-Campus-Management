import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';

class ManagementDashboard extends StatefulWidget {
  const ManagementDashboard({super.key});

  @override
  State<ManagementDashboard> createState() => _ManagementDashboardState();
}

class _ManagementDashboardState extends State<ManagementDashboard> {
  // Theme colors
  final Color primaryPurple = const Color(0xFF482541);
  final Color secondaryPurple = const Color(0xFF713B68);
  final Color backgroundColor = const Color(0xFFF4F6FA);

  int selectedIndex = 0;
  bool isDrawerOpen = false;

  // Material form controllers
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController =
      TextEditingController();

  PlatformFile? selectedFile;

  // Temporary materials list
  final List<Map<String, dynamic>> materials = [];

  final List<Map<String, dynamic>> menuItems = [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'title': 'Teacher Study Materials', 'icon': Icons.menu_book_outlined},
    {'title': 'Faculty', 'icon': Icons.people_outline},
    {'title': 'Room Allocation', 'icon': Icons.meeting_room_outlined},
    {'title': 'Resources', 'icon': Icons.inventory_2_outlined},
    {'title': 'Admissions', 'icon': Icons.school_outlined},
    {'title': 'Knowledge Base', 'icon': Icons.lightbulb_outline},
    {'title': 'Visitor Portal', 'icon': Icons.badge_outlined},
    {'title': 'User Management', 'icon': Icons.manage_accounts_outlined},
    {'title': 'Settings', 'icon': Icons.settings_outlined},
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Select sidebar page
  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  // Pick document
  Future<void> pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx', 'pptx', 'txt'],
        withData: false,
      );

      if (result != null) {
        setState(() {
          selectedFile = result.files.first;
        });
      }
    } catch (e) {
      showMessage('Unable to select file.');
    }
  }

  // Add material
  void addMaterial() {
    String title = titleController.text.trim();
    String description = descriptionController.text.trim();

    if (title.isEmpty) {
      showMessage('Please enter material title.');
      return;
    }

    if (selectedFile == null) {
      showMessage('Please select a document.');
      return;
    }

    setState(() {
      materials.insert(0, {
        'title': title,
        'description': description,
        'fileName': selectedFile!.name,
        'fileSize': selectedFile!.size,
        'extension': selectedFile!.extension ?? 'file',
        'date': DateTime.now(),
      });

      titleController.clear();
      descriptionController.clear();
      selectedFile = null;
    });

    showMessage('Study material added successfully.');
  }

  // Delete material
  void deleteMaterial(int index) {
    setState(() {
      materials.removeAt(index);
    });

    showMessage('Material deleted.');
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Main build
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 950;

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
                      child: selectedIndex == 1
                          ? buildTeacherMaterials()
                          : selectedIndex == 0
                              ? buildDashboard()
                              : buildComingSoon(),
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

  // Desktop sidebar
  Widget buildSidebar() {
    return Container(
      width: 255,
      color: primaryPurple,
      child: Column(
        children: [
          const SizedBox(height: 28),

          // Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              children: [
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.school,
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
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'SMART CAMPUS',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'MAIN MENU',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemBuilder: (context, index) {
                return sidebarItem(index);
              },
            ),
          ),

          // Profile section
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white),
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
                        ),
                      ),
                      Text(
                        'Faculty Panel',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_vert, color: Colors.white70),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Sidebar item
  Widget sidebarItem(int index) {
    bool isSelected = selectedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: isSelected
            // ignore: deprecated_member_use
            ? Colors.white.withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => changePage(index),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 13,
            ),
            child: Row(
              children: [
                Icon(
                  menuItems[index]['icon'],
                  color: isSelected ? Colors.white : Colors.white70,
                  size: 20,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Text(
                    menuItems[index]['title'],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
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

  // Mobile drawer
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
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: sidebarItem(index),
                  );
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
          bottom: BorderSide(color: Color(0xFFE8EDF3)),
        ),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(Icons.menu, color: primaryPurple),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

          Expanded(
            child: Text(
              selectedIndex == 1
                  ? 'Teacher Study Materials'
                  : selectedIndex == 0
                      ? 'Dashboard'
                      : menuItems[selectedIndex]['title'],
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B4D),
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(width: 15),

          const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFFEDE4ED),
            child: Icon(
              Icons.person,
              color: Color(0xFF482541),
            ),
          ),
        ],
      ),
    );
  }

  // Dashboard page
  Widget buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryPurple, secondaryPurple],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome to NEXORA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Manage your campus activities from one place.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: primaryPurple,
                  ),
                  onPressed: () => changePage(1),
                  child: const Text('Manage Study Materials'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Overview',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B4D),
            ),
          ),

          const SizedBox(height: 15),

          LayoutBuilder(
            builder: (context, constraints) {
              int columns = constraints.maxWidth > 850
                  ? 4
                  : constraints.maxWidth > 500
                      ? 2
                      : 1;

              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: columns == 1 ? 3.2 : 1.65,
                children: [
                  overviewCard(
                    'Total Faculty',
                    '24',
                    Icons.people_outline,
                    const Color(0xFFEDE4ED),
                  ),
                  overviewCard(
                    'Study Materials',
                    '${materials.length}',
                    Icons.menu_book_outlined,
                    const Color(0xFFE3F3F0),
                  ),
                  overviewCard(
                    'Available Rooms',
                    '12',
                    Icons.meeting_room_outlined,
                    const Color(0xFFFFF2DA),
                  ),
                  overviewCard(
                    'Resources',
                    '35',
                    Icons.inventory_2_outlined,
                    const Color(0xFFE6EDFA),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 28),

          const Text(
            'Recent Study Materials',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B4D),
            ),
          ),

          const SizedBox(height: 15),

          if (materials.isEmpty)
            emptyMaterialsMessage()
          else
            ...materials.take(3).map(
                  (material) => materialCard(
                    material,
                    materials.indexOf(material),
                  ),
                ),
        ],
      ),
    );
  }

  // Overview card
  Widget overviewCard(
    String title,
    String value,
    IconData icon,
    Color iconBackground,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8EDF3)),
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
                    color: Color(0xFF64748B),
                    fontSize: 12,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(9),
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
              color: Color(0xFF172B4D),
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Teacher Study Materials page
  Widget buildTeacherMaterials() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page heading
          const Text(
            'Teacher Study Materials',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172B4D),
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Upload and manage study documents for students and faculty.',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 25),

          // Add material form
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFFE8EDF3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add New Material',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B4D),
                  ),
                ),

                const SizedBox(height: 22),

                // Title field
                const Text(
                  'Material Title',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: titleController,
                  decoration: inputDecoration(
                    'Enter material title',
                    Icons.title,
                  ),
                ),

                const SizedBox(height: 18),

                // Description field
                const Text(
                  'Description',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: inputDecoration(
                    'Enter material description',
                    Icons.description_outlined,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Upload Document',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 10),

                // Upload box
                InkWell(
                  onTap: pickDocument,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF8FB),
                      border: Border.all(
                        // ignore: deprecated_member_use
                        color: secondaryPurple.withOpacity(0.35),
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          size: 38,
                          color: secondaryPurple,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          selectedFile == null
                              ? 'Click to upload document'
                              : selectedFile!.name,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryPurple,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Supported formats: PDF, DOCX, PPTX, TXT',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                          ),
                        ),

                        if (selectedFile != null) ...[
                          const SizedBox(height: 7),
                          Text(
                            formatFileSize(selectedFile!.size),
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // Add button
                SizedBox(
                  height: 47,
                  width: 180,
                  child: ElevatedButton.icon(
                    onPressed: addMaterial,
                    icon: const Icon(Icons.add, size: 19),
                    label: const Text('Add Material'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Materials list heading
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Uploaded Materials',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B4D),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE4ED),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${materials.length} Files',
                  style: TextStyle(
                    color: primaryPurple,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          if (materials.isEmpty)
            emptyMaterialsMessage()
          else
            ...List.generate(
              materials.length,
              (index) => materialCard(materials[index], index),
            ),
        ],
      ),
    );
  }

  // Input decoration
  InputDecoration inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontSize: 13,
      ),
      prefixIcon: Icon(
        icon,
        color: secondaryPurple,
        size: 19,
      ),
      filled: true,
      fillColor: const Color(0xFFFAFBFC),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE8EDF3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE8EDF3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: secondaryPurple),
      ),
    );
  }

  // Empty list message
  Widget emptyMaterialsMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFE8EDF3)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.folder_open_outlined,
            size: 45,
            // ignore: deprecated_member_use
            color: secondaryPurple.withOpacity(0.6),
          ),
          const SizedBox(height: 12),
          const Text(
            'No Study Materials Yet',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF172B4D),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Uploaded documents will appear here.',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  // Material card
  Widget materialCard(Map<String, dynamic> material, int index) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFE8EDF3)),
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE4ED),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.insert_drive_file_outlined,
              color: primaryPurple,
              size: 25,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  material['title'],
                  style: const TextStyle(
                    color: Color(0xFF172B4D),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                if (material['description'].toString().isNotEmpty)
                  Text(
                    material['description'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 12,
                    ),
                  ),

                const SizedBox(height: 5),

                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  children: [
                    Text(
                      material['fileName'],
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      formatFileSize(material['fileSize']),
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      formatDate(material['date']),
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Delete material',
            onPressed: () => deleteMaterial(index),
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder for other sidebar sections
  Widget buildComingSoon() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(25),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              menuItems[selectedIndex]['icon'],
              size: 48,
              color: secondaryPurple,
            ),
            const SizedBox(height: 15),
            Text(
              menuItems[selectedIndex]['title'],
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B4D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This section will be available soon.',
              style: TextStyle(
                color: Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}