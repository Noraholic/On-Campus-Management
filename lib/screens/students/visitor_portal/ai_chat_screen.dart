import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Color primaryPurple = const Color(0xFF482541);
  final Color secondaryPurple = const Color(0xFF713B68);
  final Color lavender = const Color(0xFFC6B5D8);

  final TextEditingController messageController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  List<String> messages = [];

  void sendMessage() {
    String message = messageController.text.trim();

    if (message.isEmpty) return;

    setState(() {
      messages.add(message);
      messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        automaticallyImplyLeading: false,

        title: Row(
          children: [
            Icon(Icons.auto_awesome, color: secondaryPurple, size: 25),

            const SizedBox(width: 10),

            Text(
              'Mehr AI Assistant',
              style: TextStyle(
                color: primaryPurple,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed: () {},
            child: Text('اردو', style: TextStyle(color: secondaryPurple)),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 700;

          return Center(
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 1000),

              child: Column(
                children: [
                  // CHAT AREA

                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,

                      padding: EdgeInsets.all(isMobile ? 15 : 30),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,

                        children: [
                          const SizedBox(height: 15),

                          // USER MESSAGES
                          ...messages.map((message) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18),

                              child: Align(
                                alignment: Alignment.centerRight,

                                child: Container(
                                  constraints: BoxConstraints(
                                    maxWidth: isMobile
                                        ? constraints.maxWidth * 0.85
                                        : 500,
                                  ),

                                  padding: const EdgeInsets.all(16),

                                  decoration: BoxDecoration(
                                    color: primaryPurple,
                                    borderRadius: BorderRadius.circular(18),
                                  ),

                                  child: Text(
                                    message,

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),

                  // MESSAGE INPUT
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 25,
                      vertical: 12,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      border: Border(
                        top: BorderSide(
                          // ignore: deprecated_member_use
                          color: lavender.withOpacity(0.4),
                        ),
                      ),
                    ),

                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.attach_file, color: secondaryPurple),
                        ),

                        Expanded(
                          child: TextField(
                            controller: messageController,

                            minLines: 1,
                            maxLines: 4,

                            onSubmitted: (_) => sendMessage(),

                            decoration: InputDecoration(
                              hintText:
                                  'Ask about students, policies, rooms...',

                              hintStyle: const TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),

                              filled: true,
                              fillColor: const Color(0xFFF8F7F8),

                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 12,
                              ),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        CircleAvatar(
                          radius: 21,
                          backgroundColor: secondaryPurple,

                          child: IconButton(
                            padding: EdgeInsets.zero,

                            onPressed: sendMessage,

                            icon: const Icon(
                              Icons.send,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
