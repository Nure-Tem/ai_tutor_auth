import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  bool _isTyping = false;

  final List<ChatMessage> _messages = [
    ChatMessage(
      text: "Hello! I'm your AI Tutor. Ask me anything about math, science, programming, history, or any subject you want to learn!",
      isUser: false,
    ),
  ];

  void _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isTyping) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
      _messageController.clear();
      _isTyping = true;
    });
    _scrollToBottom();

    // Simulate AI thinking
    await Future.delayed(const Duration(milliseconds: 800));

    if (mounted) {
      setState(() {
        _messages.add(ChatMessage(text: _getAIResponse(text), isUser: false));
        _isTyping = false;
      });
      _scrollToBottom();
    }
  }

  String _getAIResponse(String userMessage) {
    final lower = userMessage.toLowerCase();

    if (lower.contains('hello') || lower.contains('hi') || lower.contains('hey')) {
      return "Hello! Great to see you. What would you like to learn about today?";
    } else if (lower.contains('how are you')) {
      return "I'm doing great, thank you for asking! I'm ready to help you learn. What topic interests you?";
    } else if (lower.contains('your name') || lower.contains('who are you')) {
      return "I'm AI Tutor, your personal learning assistant! I'm here to help you understand any topic you're curious about.";
    } else if (lower.contains('math') || lower.contains('calculate') || lower.contains('equation')) {
      return "Math is fascinating! I can help with:\n• Algebra & equations\n• Calculus & derivatives\n• Geometry & trigonometry\n• Statistics & probability\n\nWhat specific math topic would you like to explore?";
    } else if (lower.contains('science') || lower.contains('physics') || lower.contains('chemistry') || lower.contains('biology')) {
      return "Science is amazing! I can help with:\n• Physics - motion, energy, waves\n• Chemistry - elements, reactions\n• Biology - cells, genetics, ecology\n\nWhich area interests you most?";
    } else if (lower.contains('programming') || lower.contains('code') || lower.contains('flutter') || lower.contains('python') || lower.contains('java')) {
      return "Programming is a valuable skill! I can help with:\n• Python - great for beginners\n• JavaScript - web development\n• Dart/Flutter - mobile apps\n• Java, C++, and more\n\nWhat language or concept are you working on?";
    } else if (lower.contains('history')) {
      return "History helps us understand the present! I can discuss:\n• Ancient civilizations\n• World wars\n• Cultural movements\n• Historical figures\n\nWhat period or event interests you?";
    } else if (lower.contains('english') || lower.contains('grammar') || lower.contains('writing')) {
      return "Language skills are essential! I can help with:\n• Grammar rules\n• Essay writing\n• Vocabulary building\n• Reading comprehension\n\nWhat would you like to improve?";
    } else if (lower.contains('thank')) {
      return "You're welcome! Feel free to ask me anything else. I'm here to help you learn!";
    } else if (lower.contains('bye') || lower.contains('goodbye')) {
      return "Goodbye! Come back anytime you want to learn something new. Happy studying! 📚";
    } else if (lower.contains('help')) {
      return "I can help you learn about:\n• Math & Science\n• Programming & Technology\n• History & Geography\n• Languages & Writing\n• And much more!\n\nJust ask me any question!";
    } else if (lower.length < 3) {
      return "Could you please provide more details? I'd love to help you learn!";
    } else {
      return "That's an interesting question! I'd be happy to help you learn more about \"$userMessage\". Could you tell me more specifically what you'd like to know?";
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.darkTeal,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.cyan,
              child: Icon(Icons.smart_toy, color: Colors.white, size: 20),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Tutor',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                Text(
                  'Online',
                  style: TextStyle(color: AppTheme.cyan, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() {
                _messages.clear();
                _messages.add(ChatMessage(
                  text: "Chat reset! How can I help you learn today?",
                  isUser: false,
                ));
              });
            },
            tooltip: 'New Chat',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return const _TypingIndicator();
                }
                return _MessageBubble(message: _messages[index]);
              },
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkTeal,
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: TextField(
                  controller: _messageController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Ask me anything...',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                    border: InputBorder.none,
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: AppTheme.cyan,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.send, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundColor: AppTheme.cyan,
            child: Icon(Icons.smart_toy, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
                bottomLeft: Radius.circular(4),
              ),
            ),
            child: const Text(
              'Typing...',
              style: TextStyle(color: AppTheme.cyan),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const _MessageBubble({required this.message});

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: message.text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            const CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.cyan,
              child: Icon(Icons.smart_toy, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: GestureDetector(
              onLongPress: () => _copyToClipboard(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: message.isUser
                      ? AppTheme.cyan
                      : Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: Radius.circular(message.isUser ? 20 : 4),
                    bottomRight: Radius.circular(message.isUser ? 4 : 20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(
                      message.text,
                      style: const TextStyle(color: Colors.white, height: 1.4),
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () => _copyToClipboard(context),
                      child: Icon(
                        Icons.copy,
                        size: 14,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (message.isUser) const SizedBox(width: 8),
        ],
      ),
    );
  }
}
