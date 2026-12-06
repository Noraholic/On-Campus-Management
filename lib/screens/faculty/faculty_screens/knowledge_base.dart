
// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:oncampus_system/core/utilis/theme.dart';

class KnowledgeBasePage extends StatefulWidget {
  const KnowledgeBasePage({super.key});

  @override
  State<KnowledgeBasePage> createState() => _KnowledgeBasePageState();
}

class _KnowledgeBasePageState extends State<KnowledgeBasePage> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  bool isTyping = false;
  int selectedChat = 0;

  final List<Map<String, dynamic>> chats = [
    {
      'title': 'New Chat',
      'messages': <Map<String, dynamic>>[],
    },
  ];

  List<Map<String, dynamic>> get messages =>
      chats[selectedChat]['messages'];

  final List<String> suggestions = [
    'Explain the college admission process',
    'What documents are required for admission?',
    'Explain the attendance policy',
    'Summarize the uploaded study material',
  ];

  static const Color primary = Color(0xFF482541);
  static const Color secondary = Color(0xFF713B68);
  static const Color background = Color(0xFFF8F6FA);
  static const Color textDark = Color(0xFF302033);
  static const Color textGrey = Color(0xFF817783);
  static const Color border = Color(0xFFECE5EF);

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  // NEW CHAT
  void newChat() {
    setState(() {
      chats.insert(0, {
        'title': 'New Chat',
        'messages': <Map<String, dynamic>>[],
      });

      selectedChat = 0;
      isTyping = false;
    });
  }

  // OPEN CHAT
  void openChat(int index) {
    setState(() {
      selectedChat = index;
      isTyping = false;
    });
  }

  // DELETE CHAT
  void deleteChat(int index) {
    setState(() {
      chats.removeAt(index);

      if (chats.isEmpty) {
        chats.add({
          'title': 'New Chat',
          'messages': <Map<String, dynamic>>[],
        });
      }

      if (selectedChat >= chats.length) {
        selectedChat = chats.length - 1;
      } else if (selectedChat > index) {
        selectedChat--;
      }
    });
  }

  // SEND MESSAGE
  void sendMessage([String? suggestion]) {
    final text = (suggestion ?? messageController.text).trim();

    if (text.isEmpty || isTyping) return;

    final currentChat = chats[selectedChat];

    setState(() {
      if (currentChat['title'] == 'New Chat') {
        currentChat['title'] =
            text.length > 28 ? '${text.substring(0, 28)}...' : text;
      }

      currentChat['messages'].add({
        'text': text,
        'isUser': true,
      });

      isTyping = true;
      messageController.clear();
    });

    _scrollToBottom();

    // DEMO RESPONSE
    // Real AI API/backend will be connected later.
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;

      setState(() {
        currentChat['messages'].add({
          'text':
              'Thank you for your question. NEXORA AI will provide an answer using the college knowledge base once the AI API and document retrieval system are connected.',
          'isUser': false,
        });

        if (chats[selectedChat] == currentChat) {
          isTyping = false;
        }
      });

      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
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

  void showNotice(String message) {
    Get.snackbar(
      'NEXORA AI',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: primary,
      colorText: Colors.white,
      margin: const EdgeInsets.all(14),
    );
  }

  // MAIN RESPONSIVE LAYOUT
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 650;

        return Container(
          color: background,
          child: SafeArea(
            child: Row(
              children: [
                // DESKTOP CHAT HISTORY PANEL
                if (!isMobile) _buildChatSidebar(),

                // AI CHAT AREA
                Expanded(
                  child: Column(
                    children: [
                      _buildTopBar(isMobile),

                      Expanded(
                        child: messages.isEmpty
                            ? _buildWelcomeScreen(isMobile)
                            : _buildConversation(isMobile),
                      ),

                      _buildMessageComposer(isMobile),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // CHAT HISTORY PANEL
  // Different from the main NEXORA navigation sidebar.
  Widget _buildChatSidebar() {
    return Container(
      width: 235,
      decoration: const BoxDecoration(
        color: Color(0xFFF0EAF3),
        border: Border(
          right: BorderSide(color: Color(0xFFE5DCE9)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 23),

          // AI BRAND
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Row(
              children: [
                Container(
                  height: 39,
                  width: 39,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF713B68),
                        Color(0xFFAA7BA6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXORA AI',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'SMART ASSISTANT',
                        style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 1,
                          color: textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // NEW CHAT BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: InkWell(
              onTap: newChat,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [primary, secondary],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withOpacity(0.16),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 19,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'New Conversation',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // HISTORY HEADING
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 17),
            child: Row(
              children: [
                Icon(
                  Icons.history,
                  size: 15,
                  color: secondary,
                ),
                SizedBox(width: 7),
                Text(
                  'CHAT HISTORY',
                  style: TextStyle(
                    color: textGrey,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // CHAT LIST
          Expanded(
            child: chats.isEmpty
                ? const Center(
                    child: Text(
                      'No conversations yet',
                      style: TextStyle(
                        color: textGrey,
                        fontSize: 11,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: chats.length,
                    itemBuilder: (context, index) {
                      final isSelected = selectedChat == index;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(11),
                          border: isSelected
                              ? Border.all(color: border)
                              : null,
                        ),
                        child: InkWell(
                          onTap: () => openChat(index),
                          borderRadius: BorderRadius.circular(11),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 11,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.chat_bubble_outline,
                                  size: 15,
                                  color: isSelected ? secondary : textGrey,
                                ),
                                const SizedBox(width: 9),

                                Expanded(
                                  child: Text(
                                    chats[index]['title'],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: textDark,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),

                                InkWell(
                                  onTap: () => deleteChat(index),
                                  child: Icon(
                                    Icons.close,
                                    size: 15,
                                    color: isSelected
                                        ? secondary
                                        : Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // BOTTOM INFO CARD
          Container(
            margin: const EdgeInsets.all(13),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: border),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.shield_outlined,
                  color: secondary,
                  size: 19,
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    'College knowledge assistant',
                    style: TextStyle(
                      fontSize: 10,
                      color: textDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TOP BAR
  Widget _buildTopBar(bool isMobile) {
    return Container(
      height: 66,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 13 : 23,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: border),
        ),
      ),
      child: Row(
        children: [
          if (isMobile) ...[
            IconButton(
              tooltip: 'Chat history',
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) {
                    return Container(
                      height: MediaQuery.of(context).size.height * 0.75,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF0EAF3),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(22),
                        ),
                      ),
                      child: _buildMobileHistory(),
                    );
                  },
                );
              },
              icon: const Icon(
                Icons.history,
                color: secondary,
              ),
            ),
          ],

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'AI Knowledge Assistant',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Ask questions about your college',
                  style: TextStyle(
                    color: textGrey,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7EF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.circle,
                  size: 7,
                  color: Color(0xFF28A66A),
                ),
                SizedBox(width: 6),
                Text(
                  'AI Ready',
                  style: TextStyle(
                    color: Color(0xFF278254),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          IconButton(
            tooltip: 'New chat',
            onPressed: newChat,
            icon: const Icon(
              Icons.add_comment_outlined,
              color: secondary,
              size: 21,
            ),
          ),
        ],
      ),
    );
  }

  // MOBILE CHAT HISTORY
  Widget _buildMobileHistory() {
    return Column(
      children: [
        const SizedBox(height: 12),

        Container(
          width: 38,
          height: 4,
          decoration: BoxDecoration(
            color: const Color(0xFFD7C9DA),
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 14),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Chat History',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: InkWell(
            onTap: () {
              newChat();
              Navigator.pop(context);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.add, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Start New Chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        Expanded(
          child: ListView.builder(
            itemCount: chats.length,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(
                  Icons.chat_bubble_outline,
                  color: secondary,
                  size: 19,
                ),
                title: Text(
                  chats[index]['title'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: textDark,
                  ),
                ),
                selected: selectedChat == index,
                selectedTileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onTap: () {
                  openChat(index);
                  Navigator.pop(context);
                },
                trailing: IconButton(
                  onPressed: () => deleteChat(index),
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: textGrey,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // WELCOME SCREEN
  Widget _buildWelcomeScreen(bool isMobile) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 17 : 35,
          vertical: 22,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // AI ICON
              Container(
                height: isMobile ? 72 : 88,
                width: isMobile ? 72 : 88,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF482541),
                      Color(0xFF9A6B94),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(27),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withOpacity(0.20),
                      blurRadius: 25,
                      offset: const Offset(0, 9),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: isMobile ? 34 : 42,
                ),
              ),

              const SizedBox(height: 23),

              Text(
                'Your College AI Assistant',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 21 : 27,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),

              const SizedBox(height: 9),

              const Text(
                'Ask anything about college information, academic policies,\n'
                'documents and study materials.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.7,
                  color: textGrey,
                ),
              ),

              const SizedBox(height: 34),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'SUGGESTED QUESTIONS',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 1.3,
                    fontWeight: FontWeight.bold,
                    color: secondary,
                  ),
                ),
              ),

              const SizedBox(height: 13),

              ...suggestions.map(
                (suggestion) => _suggestionCard(suggestion),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EAF3),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      color: secondary,
                      size: 20,
                    ),
                    SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        'Get assistance using college information and '
                        'approved academic documents.',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.5,
                          color: textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // SUGGESTION CARD
  Widget _suggestionCard(String text) {
    return InkWell(
      onTap: () => sendMessage(text),
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(13),
          boxShadow: [
            BoxShadow(
              color: primary.withOpacity(0.025),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFF0EAF3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.chat_outlined,
                color: secondary,
                size: 17,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 13,
              color: textGrey,
            ),
          ],
        ),
      ),
    );
  }

  // CHAT CONVERSATION
  Widget _buildConversation(bool isMobile) {
    return ListView.builder(
      controller: scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 35,
        vertical: 25,
      ),
      itemCount: messages.length + (isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == messages.length) {
          return _typingIndicator();
        }

        final message = messages[index];

        return _messageBubble(
          message['text'],
          message['isUser'],
          isMobile,
        );
      },
    );
  }

  // MESSAGE BUBBLE
  Widget _messageBubble(
    String text,
    bool isUser,
    bool isMobile,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 23),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primary, secondary],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 11),
          ],

          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: isMobile ? 280 : 560,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 13,
              ),
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFFECE2EF) : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
                border: Border.all(color: border),
                boxShadow: [
                  BoxShadow(
                    color: primary.withOpacity(0.025),
                    blurRadius: 7,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.65,
                  color: textDark,
                ),
              ),
            ),
          ),

          if (isUser) const SizedBox(width: 4),
        ],
      ),
    );
  }

  // TYPING INDICATOR
  Widget _typingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(left: 47, bottom: 18),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 13,
              width: 13,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: secondary,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'NEXORA AI is thinking...',
              style: TextStyle(
                color: textGrey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // MESSAGE COMPOSER
  Widget _buildMessageComposer(bool isMobile) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        isMobile ? 10 : 25,
        13,
        isMobile ? 10 : 25,
        12,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: border),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 780),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8FB),
                  border: Border.all(color: border),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      tooltip: 'Attach document',
                      onPressed: () {
                        showNotice(
                          'Document attachment will be connected later.',
                        );
                      },
                      icon: const Icon(
                        Icons.attach_file,
                        color: secondary,
                        size: 20,
                      ),
                    ),

                    Expanded(
                      child: TextField(
                        controller: messageController,
                        minLines: 1,
                        maxLines: 5,
                        onSubmitted: (_) => sendMessage(),
                        decoration: const InputDecoration(
                          hintText: 'Ask anything about your college...',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Color(0xFFA399A5),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    const SizedBox(width: 7),

                    Container(
                      height: 42,
                      width: 42,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [primary, secondary],
                        ),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: isTyping ? null : sendMessage,
                        icon: const Icon(
                          Icons.arrow_upward,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 9),

              const Text(
                'NEXORA AI can make mistakes. Verify important information '
                'with official college documents.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF9A909D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}