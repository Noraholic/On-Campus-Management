import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:oncampus_system/core/utilis/theme.dart';

class TeachersScreen extends StatefulWidget {
  const TeachersScreen({super.key});

  @override
  State<TeachersScreen> createState() => _TeachersScreenState();
}

class _TeachersScreenState extends State<TeachersScreen> {

  TextEditingController titleController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  String selectedPdf = '';

  List<String> uploadedDocuments = [
    'Data Structures.pdf',
    'Database Systems.pdf',
    'Operating Systems.pdf',
  ];

  Future<void> selectPdf() async {

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        selectedPdf = result.files.single.name;
      });
    }
  }

  // Sidebar

  Widget sideBar() {

    return Container(
      width: 230,
      height: double.infinity,
      color: AppColors.primaryPurple,

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [

                  Container(
                    height: 9,
                    width: 9,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                  ),

                  SizedBox(width: 6),

                  Container(
                    height: 9,
                    width: 9,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                  ),

                  SizedBox(width: 6),

                  Container(
                    height: 9,
                    width: 9,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Container(
                      height: 2,
                      color: AppColors.white,
                    ),
                  ),

                ],
              ),
            ),

            SizedBox(height: 20),

            Divider(color: AppColors.white),

            SizedBox(height: 20),

            Center(
              child: Icon(
                Icons.school,
                color: AppColors.white,
                size: 40,
              ),
            ),

            SizedBox(height: 10),

            Center(
              child: Text(
                'NEXORA',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Center(
              child: Text(
                'Smart Campus',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 13,
                ),
              ),
            ),

            SizedBox(height: 40),

            Padding(
              padding: EdgeInsets.all(14),
              child: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Row(
                  children: [

                    Icon(
                      Icons.home,
                      color: AppColors.white,
                    ),

                    SizedBox(width: 15),

                    Text(
                      'Dashboard',
                      style: TextStyle(
                        color: AppColors.white,
                      ),
                    ),

                  ],
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 12),
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.secondaryPurple,
                borderRadius: BorderRadius.circular(10),
              ),

              child: Row(
                children: [

                  Icon(
                    Icons.people,
                    color: AppColors.white,
                  ),

                  SizedBox(width: 15),

                  Text(
                    'Teacher Data',
                    style: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  // Main Screen

  Widget mainContent(bool isMobile) {

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.background,
      padding: EdgeInsets.all(isMobile ? 16 : 30),

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Mobile Menu Button

            if (isMobile)

              Builder(
                builder: (context) {

                  return Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      icon: Icon(
                        Icons.menu,
                        color: AppColors.primaryPurple,
                        size: 30,
                      ),
                    ),
                  );

                },
              ),

            Text(
              'Teacher Data Portal',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontSize: isMobile ? 23 : 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Upload and manage your subject documents.',
              style: TextStyle(
                color: AppColors.iconGrey,
                fontSize: 14,
              ),
            ),

            SizedBox(height: 30),

            Text(
              'Title',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Enter document title',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Subject',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            TextField(
              controller: subjectController,
              decoration: InputDecoration(
                hintText: 'Enter subject name',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Description',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Write description here...',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            SizedBox(height: 25),

            Text(
              'Upload PDF Document',
              style: TextStyle(
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(
                  color: AppColors.borderGrey,
                ),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                children: [

                  Icon(
                    Icons.cloud_upload,
                    color: AppColors.secondaryPurple,
                    size: 50,
                  ),

                  SizedBox(height: 12),

                  Text(
                    selectedPdf == ''
                        ? 'Select your PDF document'
                        : selectedPdf,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.primaryPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Only PDF files are allowed',
                    style: TextStyle(
                      color: AppColors.iconGrey,
                      fontSize: 12,
                    ),
                  ),

                  SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: selectPdf,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondaryPurple,
                      foregroundColor: AppColors.white,
                    ),
                    child: Text('Choose PDF'),
                  ),

                ],
              ),
            ),

            SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {

                if (selectedPdf != '') {

                  Get.snackbar(
                    'Success',
                    'Material added successfully',
                  );

                } else {

                  Get.snackbar(
                    'Required',
                    'Please select a PDF first',
                  );

                }

              },

              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                foregroundColor: AppColors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),

              child: Text('Add Material'),
            ),

            SizedBox(height: 25),

            Builder(
              builder: (context) {

                return ElevatedButton(
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryPurple,
                    foregroundColor: AppColors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 14,
                    ),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Icon(Icons.picture_as_pdf),

                      SizedBox(width: 10),

                      Text('View Documents'),

                    ],
                  ),
                );

              },
            ),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Mobile Navigation Drawer

      drawer: Drawer(
        width: 230,
        child: sideBar(),
      ),

      // Documents Drawer

      endDrawer: Drawer(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              color: AppColors.primaryPurple,
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Icon(
                    Icons.picture_as_pdf,
                    color: AppColors.white,
                    size: 35,
                  ),

                  SizedBox(height: 15),

                  Text(
                    selectedPdf == ''
                        ? 'No PDF Selected'
                        : selectedPdf,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'Selected Document',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                    ),
                  ),

                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.all(15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Multiple Documents',
                  style: TextStyle(
                    color: AppColors.primaryPurple,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                children: [

                  ListTile(
                    leading: Icon(
                      Icons.picture_as_pdf,
                      color: AppColors.secondaryPurple,
                    ),
                    title: Text(uploadedDocuments[0]),
                    subtitle: Text('Study Material'),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.picture_as_pdf,
                      color: AppColors.secondaryPurple,
                    ),
                    title: Text(uploadedDocuments[1]),
                    subtitle: Text('Study Material'),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.picture_as_pdf,
                      color: AppColors.secondaryPurple,
                    ),
                    title: Text(uploadedDocuments[2]),
                    subtitle: Text('Study Material'),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
      
      body: LayoutBuilder(
        builder: (context, constraints) {

          final bool isDesktop = constraints.maxWidth >= 900;
          //final bool isMobile = !isDesktop;

          if (isDesktop) {

            return Row(
              children: [

                sideBar(),

                Expanded(
                  child: mainContent(false),
                ),

              ],
            );

          } else {

            return mainContent(true);
           }
        },
      ),
    );
  }
}

