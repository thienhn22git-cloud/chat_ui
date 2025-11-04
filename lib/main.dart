import 'package:flutter/material.dart';

void main() {
  runApp(const ChatApp());
}

// Lớp (class) cơ bản để lưu trữ dữ liệu tin nhắn
class ChatMessage {
  final String text;
  final bool isSentByMe;

  ChatMessage({required this.text, required this.isSentByMe});
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Chat UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ChatScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  // Dữ liệu giả lập cho danh sách tin nhắn
  final List<ChatMessage> _messages = [
    ChatMessage(text: 'Chào bạn!', isSentByMe: false),
    ChatMessage(text: 'Chào, tôi có thể giúp gì cho bạn?', isSentByMe: true),
    ChatMessage(text: 'Bạn có thể tạo cho tôi một giao diện chat không?', isSentByMe: false),
    ChatMessage(text: 'Tất nhiên rồi! Đây là một ví dụ sử dụng ListView, Row, Column và Container.', isSentByMe: true),
    ChatMessage(text: 'Nó trông tuyệt đấy!', isSentByMe: false),
    ChatMessage(text: 'Các bong bóng tin nhắn được tạo động phải không?', isSentByMe: false),
    ChatMessage(text: 'Đúng vậy. Chúng ta dùng một widget riêng và truyền vào trạng thái "isSentByMe" để quyết định màu sắc và căn lề.', isSentByMe: true),
    ChatMessage(text: 'Cảm ơn nhiều nhé!', isSentByMe: false),
  ];

  // Hàm để xây dựng khu vực nhập văn bản
  Widget _buildTextComposer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      // Sử dụng Container để tạo đường viền phía trên
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          top: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.photo_camera),
            onPressed: () {
              // Chức năng giả lập
            },
          ),
          // Sử dụng Expanded để TextField lấp đầy không gian còn lại
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration.collapsed(
                hintText: 'Gửi tin nhắn...',
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () {
              // Chức năng giả lập:
              // Trong ứng dụng thật, bạn sẽ thêm tin nhắn mới vào _messages
              // và gọi setState(() {}) để cập nhật giao diện.
              _controller.clear();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat UI Clone'),
      ),
      body: Column( // Sử dụng Column để chia màn hình thành 2 phần
        children: [
          // 1. Danh sách tin nhắn (lấp đầy không gian)
          Expanded(
            // Sử dụng ListView.builder để tạo danh sách cuộn hiệu quả
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              // reverse: true giúp ListView bắt đầu từ dưới lên (giống chat)
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (BuildContext context, int index) {
                // Sắp xếp lại danh sách để hiển thị đúng thứ tự khi reverse
                final message = _messages[_messages.length - 1 - index];
                return MessageBubble(
                  text: message.text,
                  isSentByMe: message.isSentByMe,
                );
              },
            ),
          ),
          // 2. Khung nhập liệu (ở dưới cùng)
          _buildTextComposer(),
        ],
      ),
    );
  }
}

// Widget tùy chỉnh cho Bong bóng Tin nhắn (Message Bubble)
class MessageBubble extends StatelessWidget {
  final String text;
  final bool isSentByMe;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isSentByMe,
  });

  @override
  Widget build(BuildContext context) {
    // Sử dụng Row để căn lề bong bóng sang trái hoặc phải
    return Row(
      // Căn lề tin nhắn
      mainAxisAlignment:
          isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        // Sử dụng Container để tạo bong bóng
        Container(
          // Giới hạn chiều rộng tối đa của bong bóng
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7,
          ),
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
          margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          decoration: BoxDecoration(
            // Màu sắc động dựa trên người gửi
            color: isSentByMe ? Colors.blue[100] : Colors.grey[300],
            borderRadius: BorderRadius.circular(16.0),
          ),
          // Nội dung tin nhắn
          child: Text(
            text,
            style: const TextStyle(color: Colors.black87),
          ),
        ),
      ],
    );
  }
}