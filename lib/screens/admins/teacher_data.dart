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

   Widget sideBar() {

    return Container(
      width: 230,
      height: double.infinity,
      color: AppColors.primaryPurple,

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: 35),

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

            InkWell(
              onTap: () {
                Get.back();
              },
              child: Padding(
                padding: EdgeInsets.all(14),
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

            InkWell(
              onTap: () {
                Get.to(() => const BasicTeacherPage(title: 'Students'));
              },
              child: Padding(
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
            ),

            InkWell(
              onTap: () {
                Get.to(() => const BasicTeacherPage(title: 'Departments'));
              },
              child: Padding(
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
            ),

            InkWell(
              onTap: () {
                Get.to(() => const BasicTeacherPage(title: 'Classes & Sections'));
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

            InkWell(
              onTap: () {
                Get.to(() => const BasicTeacherPage(title: 'Settings'));
              },
              child: Padding(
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
            ),

            SizedBox(height: 15),

            Divider(color: AppColors.white),

            InkWell(
              onTap: () {
                Get.snackbar(
                  'Logout',
                  'Logout functionality will be available soon.',
                );
              },
              child: Padding(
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
            ),

          ],
        ),
      ),
    );
  }

  
  Widget uploadedDocumentsSection() {

    return Container(
      width: double.infinity,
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
            'Uploaded Documents',
            style: TextStyle(
              color: AppColors.primaryPurple,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 8),

          Divider(),

          SizedBox(
            height: 150,

            child: ListView.builder(
              itemCount: uploadedDocuments.length,

              itemBuilder: (context, index) {

                return Column(
                  children: [

                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 5,
                      ),

                      leading: Icon(
                        Icons.picture_as_pdf,
                        color: AppColors.secondaryPurple,
                        size: 25,
                      ),

                      title: Text(
                        uploadedDocuments[index],
                        style: TextStyle(
                          color: AppColors.primaryPurple,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),

                      subtitle: Text(
                        'Study Material',
                        style: TextStyle(
                          color: AppColors.iconGrey,
                          fontSize: 11,
                        ),
                      ),
                    ),

                    Divider(height: 1),

                  ],
                );
              },
            ),
          ),

        ],
      ),
    );
  }

  // Main Content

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

                  setState(() {
                    uploadedDocuments.insert(0, selectedPdf);
                    selectedPdf = '';
                  });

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

            uploadedDocumentsSection(),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      drawer: Drawer(
        width: 230,
        child: sideBar(),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {

          final bool isDesktop = constraints.maxWidth >= 900;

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

class BasicTeacherPage extends StatelessWidget {

  final String title;

  const BasicTeacherPage({
    super.key,
    required this.title,
   }
  );

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.white,
        title: Text(title),
      ),

      body: Center(
        child: Text(
          '$title Page',
          style: TextStyle(
            color: AppColors.primaryPurple,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}



// import 'package:material_ui/material_ui.dart';
// import 'package:get/get.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:oncampus_system/core/utilis/theme.dart';

// class TeachersScreen extends StatefulWidget {
//   final ValueChanged<int>? onMaterialsChanged;

//   const TeachersScreen({
//     super.key,
//     this.onMaterialsChanged,
//   });

//   @override
//   State<TeachersScreen> createState() => _TeachersScreenState();
// }

// class _TeachersScreenState extends State<TeachersScreen> {

//    final TextEditingController titleController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();

//   PlatformFile? selectedFile;

//   final List<Map<String, dynamic>> materials = [];

//   @override
//   void dispose() {
//     titleController.dispose();
//     descriptionController.dispose();
//     super.dispose();
//   }

//   void showMessage(String message) {
//     Get.snackbar(
//       'NEXORA',
//       message,
//       snackPosition: SnackPosition.BOTTOM,
//       margin: const EdgeInsets.all(16),
//       backgroundColor: AppColors.primaryPurple,
//       colorText: AppColors.white,
//       duration: const Duration(seconds: 3),
//     );
//   }

//   Future<void> pickDocument() async {
//     try {
//       FilePickerResult? result =
//           await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         allowedExtensions: ['pdf', 'docx', 'pptx', 'txt'],
//         withData: false,
//       );

//       if (result != null) {
//         setState(() {
//           selectedFile = result.files.first;
//         });
//       }
//     } catch (e) {
//       showMessage('Unable to select file.');
//     }
//   }

//  void addMaterial() {

//     String title = titleController.text.trim();
//     String description = descriptionController.text.trim();

//     if (title.isEmpty) {
//       showMessage('Please enter material title.');
//     } else if (selectedFile == null) {
//       showMessage('Please select a document.');
//     } else {

//       setState(() {
//         materials.insert(0, {
//           'title': title,
//           'description': description,
//           'fileName': selectedFile!.name,
//           'fileSize': selectedFile!.size,
//           'date': DateTime.now(),
//         });

//         titleController.clear();
//         descriptionController.clear();
//         selectedFile = null;
//       });

//       widget.onMaterialsChanged?.call(materials.length);

//       showMessage('Study material added successfully.');
//     }
//   }

//   void deleteMaterial(int index) {

//     setState(() {
//       materials.removeAt(index);
//     });

//     widget.onMaterialsChanged?.call(materials.length);

//     showMessage('Material deleted.');
//   }

//   String formatFileSize(int bytes) {

//     if (bytes < 1024) {
//       return '$bytes B';
//     } else if (bytes < 1024 * 1024) {
//       return '${(bytes / 1024).toStringAsFixed(1)} KB';
//     } else {
//       return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
//     }
//   }

//   String formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

  
//   InputDecoration inputDecoration(String hint, IconData icon) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(
//         color: AppColors.iconGrey,
//         fontSize: 13,
//       ),
//       prefixIcon: Icon(
//         icon,
//         color: AppColors.secondaryPurple,
//         size: 19,
//       ),
//       filled: true,
//       fillColor: AppColors.background,
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: 15,
//         vertical: 14,
//       ),

//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(
//           color: AppColors.borderGrey,
//         ),
//       ),

//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(
//           color: AppColors.borderGrey,
//         ),
//       ),

//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(
//           color: AppColors.secondaryPurple,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       backgroundColor: AppColors.background,

//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(25),

//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,

//           children: [

//             const Text(
//               'Teacher Study Materials',
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.textDark,
//               ),
//             ),

//             const SizedBox(height: 7),

//             const Text(
//               'Upload and manage study documents for students and faculty.',
//               style: TextStyle(
//                 fontSize: 13,
//                 color: AppColors.iconGrey,
//               ),
//             ),

//             const SizedBox(height: 25),

//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(22),

//               decoration: BoxDecoration(
//                 color: AppColors.white,
//                 borderRadius: BorderRadius.circular(15),
//                 border: Border.all(
//                   color: AppColors.borderGrey,
//                 ),
//               ),

//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,

//                 children: [

//                   const Text(
//                     'Add New Material',
//                     style: TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.textDark,
//                     ),
//                   ),

//                   const SizedBox(height: 22),

//                   const Text(
//                     'Material Title',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   TextField(
//                     controller: titleController,
//                     decoration: inputDecoration(
//                       'Enter material title',
//                       Icons.title,
//                     ),
//                   ),

//                   const SizedBox(height: 18),

//                   const Text(
//                     'Description',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   TextField(
//                     controller: descriptionController,
//                     maxLines: 3,
//                     decoration: inputDecoration(
//                       'Enter material description',
//                       Icons.description_outlined,
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   const Text(
//                     'Upload Document',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   InkWell(
//                     onTap: pickDocument,
//                     borderRadius: BorderRadius.circular(12),

//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(22),

//                       decoration: BoxDecoration(
//                         color: AppColors.background,
//                         border: Border.all(
//                           color: AppColors.secondaryPurple.withValues(alpha:0.35),
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),

//                       child: Column(
//                         children: [

//                           const Icon(
//                             Icons.cloud_upload_outlined,
//                             size: 38,
//                             color: AppColors.secondaryPurple,
//                           ),

//                           const SizedBox(height: 10),

//                           Text(
//                             selectedFile == null
//                                 ? 'Click to upload document'
//                                 : selectedFile!.name,

//                             textAlign: TextAlign.center,

//                             style: const TextStyle(
//                               color: AppColors.primaryPurple,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 13,
//                             ),
//                           ),

//                           const SizedBox(height: 6),

//                           const Text(
//                             'Upload any PDF',
//                             textAlign: TextAlign.center,

//                             style: TextStyle(
//                               color: AppColors.iconGrey,
//                               fontSize: 11,
//                             ),
//                           ),

//                           if (selectedFile != null) ...[

//                             const SizedBox(height: 7),

//                             Text(
//                               formatFileSize(selectedFile!.size),
//                               style: const TextStyle(
//                                 color: AppColors.iconGrey,
//                                 fontSize: 11,
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 22),

//                   SizedBox(
//                     height: 47,
//                     width: 180,

//                     child: ElevatedButton.icon(
//                       onPressed: addMaterial,

//                       icon: const Icon(
//                         Icons.add,
//                         size: 19,
//                       ),

//                       label: const Text('Add Material'),

//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primaryPurple,
//                         foregroundColor: AppColors.white,

//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(9),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 28),

//              Row(
//               children: [

//                 const Expanded(
//                   child: Text(
//                     'Uploaded Materials',
//                     style: TextStyle(
//                       fontSize: 19,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.textDark,
//                     ),
//                   ),
//                 ),

//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 7,
//                   ),

//                   decoration: BoxDecoration(
//                     color: AppColors.secondaryPurple.withValues(alpha:0.12),
//                     borderRadius: BorderRadius.circular(20),
//                   ),

//                   child: Text(
//                     '${materials.length} Files',
//                     style: const TextStyle(
//                       color: AppColors.primaryPurple,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 15),

//             if (materials.isEmpty)

//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(30),

//                 decoration: BoxDecoration(
//                   color: AppColors.white,
//                   borderRadius: BorderRadius.circular(13),
//                   border: Border.all(
//                     color: AppColors.borderGrey,
//                   ),
//                 ),

//                 child: const Column(
//                   children: [

//                     Icon(
//                       Icons.folder_open_outlined,
//                       size: 45,
//                       color: AppColors.secondaryPurple,
//                     ),

//                     SizedBox(height: 12),

//                     Text(
//                       'No Study Materials Yet',
//                       style: TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.textDark,
//                       ),
//                     ),

//                     SizedBox(height: 6),

//                     Text(
//                       'Uploaded documents will appear here.',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: AppColors.iconGrey,
//                       ),
//                     ),
//                   ],
//                 ),
//               )

//             else

//               ...List.generate(
//                 materials.length,

//                 (index) {

//                   return Container(
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(bottom: 12),
//                     padding: const EdgeInsets.all(16),

//                     decoration: BoxDecoration(
//                       color: AppColors.white,
//                       borderRadius: BorderRadius.circular(13),
//                       border: Border.all(
//                         color: AppColors.borderGrey,
//                       ),
//                     ),

//                     child: Row(
//                       children: [

//                         // File Icon
//                         Container(
//                           height: 48,
//                           width: 48,

//                           decoration: BoxDecoration(
//                             color: AppColors.secondaryPurple.withValues(alpha:0.12),
//                             borderRadius: BorderRadius.circular(11),
//                           ),

//                           child: const Icon(
//                             Icons.insert_drive_file_outlined,
//                             color: AppColors.primaryPurple,
//                             size: 25,
//                           ),
//                         ),

//                         const SizedBox(width: 14),

//                         // File Details
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,

//                             children: [

//                               Text(
//                                 materials[index]['title'],
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.textDark,
//                                 ),
//                               ),

//                               if (materials[index]['description'].isNotEmpty) ...[

//                                 const SizedBox(height: 4),

//                                 Text(
//                                   materials[index]['description'],
//                                   style: const TextStyle(
//                                     fontSize: 12,
//                                     color: AppColors.iconGrey,
//                                   ),
//                                 ),
//                               ],

//                               const SizedBox(height: 5),

//                               Text(
//                                 '${materials[index]['fileName']} • '
//                                 '${formatFileSize(materials[index]['fileSize'])}',

//                                 style: const TextStyle(
//                                   fontSize: 11,
//                                   color: AppColors.iconGrey,
//                                 ),
//                               ),

//                               const SizedBox(height: 3),

//                               Text(
//                                 formatDate(materials[index]['date']),
//                                 style: const TextStyle(
//                                   fontSize: 11,
//                                   color: AppColors.iconGrey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         IconButton(
//                           onPressed: () {
//                             deleteMaterial(index);
//                           },

//                           icon: const Icon(
//                             Icons.delete_outline,
//                             color: Colors.red,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }


