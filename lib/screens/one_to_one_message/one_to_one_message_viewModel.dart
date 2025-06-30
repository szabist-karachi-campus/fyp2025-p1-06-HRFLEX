import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_company.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/models/chat_model.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/repositories/chat_room_repository.dart';
import 'package:hrflex/repositories/profile_repository.dart';
import 'package:hrflex/screens/utility_screens/pdf_view_screen.dart';
import 'package:hrflex/services/chat_socket_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';
import 'package:url_launcher/url_launcher.dart';

class OneToOneMessageViewmodel extends BaseViewModel {
  final ChatService _chatService;
  late BuildContext context;
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;
  List<ProfileAll> profiles = [];
  ProfileAll? dmSenderUsser;

  OneToOneMessageViewmodel(this._chatService, this.context);

  TextEditingController msgController = TextEditingController();
  List<ChatMessage> _messages = [];
  List<Map<String, dynamic>> _chatItems = [];

  List<ChatMessage> get messages => _messages;

  bool isFocus = false;
  late String roomId;
  String? senderId;

  Future<void> initCompanyMonitoriing({required ChatRoom room}) async {
    isLoading = true;
    notifyListeners();
    // final receivers = getAllExceptFirst(room.participants);
    profiles = await ProfileRepository().getProfilesByIds(
        GlobalizationEmployee.employee?.company_id ??
            GlobalizationCompany.company?.id ??
            "",
        room.participants);
    this.roomId = room.id;

    _chatService.connect();
    _chatService.joinRoom(roomId);

    loadPreviousMessages(roomId);

    _chatService.socket.on('receive_message', (data) {
      final msg = ChatMessage.fromJson(data);
      _messages.add(msg);
      _buildChatItems();
      notifyListeners();

      Future.delayed(Duration(milliseconds: 100), scrollToBottom);
      isLoading = false;
      notifyListeners();
    });

    isLoading = false;
    notifyListeners();
  }

  /// Call this on screen open
  void initChat(
      // {required String roomId,
      {required ChatRoom room}) async {
    isLoading = true;
    notifyListeners();
    // final receivers = getAllExceptFirst(room.participants);
    profiles = await ProfileRepository().getProfilesByIds(
        GlobalizationEmployee.employee?.company_id ??
            GlobalizationCompany.company?.id ??
            "",
        room.participants);
    dmSenderUsser = profiles[0];

    this.roomId = room.id;
    this.senderId = GlobalizationEmployee.employee?.id ?? "";

    _chatService.connect();
    _chatService.joinRoom(roomId);

    loadPreviousMessages(roomId);

    _chatService.socket.on('receive_message', (data) {
      final msg = ChatMessage.fromJson(data);
      _messages.add(msg);
      _buildChatItems();
      notifyListeners();

      Future.delayed(Duration(milliseconds: 100), scrollToBottom);
    });
    isLoading = false;
    notifyListeners();
  }

  void sendMessage(String message) {
    if (message.trim().isEmpty) return;

    final newMessage = ChatMessage(
      id: UniqueKey().toString(),
      roomId: roomId,
      sender: senderId ?? "",
      content: message,
      type: MessageType.text,
      timestamp: DateTime.now(),
    );

    // _messages.add(newMessage);
    _buildChatItems();
    notifyListeners();

    _chatService.sendMessage(
      roomId: roomId,
      senderId: senderId ?? "",
      content: message,
    );

    msgController.clear();

    Future.delayed(Duration(milliseconds: 100), scrollToBottom);
  }

  Future<void> loadPreviousMessages(String roomId) async {
    try {
      final messages = await ChatRoomRepository().fetchMessages(roomId);
      _messages = messages;
      _buildChatItems();

      notifyListeners();
      SchedulerBinding.instance
          .addPostFrameCallback((_) => scrollToBottom(milliseconds: 1));
    } catch (e) {
      print("Failed to load messages: $e");
      CommonWidgets().snackBar("Error while loading messages", context);
    }
  }

  void _buildChatItems() {
    _chatItems.clear();

    if (_messages.isEmpty) return;

    // Sort messages by timestamp
    _messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

    DateTime? lastDate;

    for (int i = 0; i < _messages.length; i++) {
      final message = _messages[i];
      final messageDate = DateTime(
        message.timestamp.year,
        message.timestamp.month,
        message.timestamp.day,
      );

      // Add date divider if this is a new day
      if (lastDate == null || !_isSameDay(lastDate, messageDate)) {
        _chatItems.add({
          'type': 'date',
          'date': messageDate,
        });
        lastDate = messageDate;
      }

      // Determine if we should show avatar
      bool showAvatar = false;
      if (i == 0) {
        showAvatar = true;
      } else {
        final previousMessage = _messages[i - 1];
        final previousMessageDate = DateTime(
          previousMessage.timestamp.year,
          previousMessage.timestamp.month,
          previousMessage.timestamp.day,
        );

        // Show avatar if different sender or different day
        if (previousMessage.sender != message.sender ||
            !_isSameDay(messageDate, previousMessageDate)) {
          showAvatar = true;
        }
      }

      // Add message
      _chatItems.add({
        'type': 'message',
        'message': message,
        'showAvatar': showAvatar,
      });
    }
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  int getItemCount() {
    return _chatItems.length;
  }

  Map<String, dynamic> getItemAt(int index) {
    return _chatItems[index];
  }

  void scrollToBottom({int milliseconds = 300}) {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: milliseconds),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> pickDocument(OneToOneMessageViewmodel viewModel) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'txt',
          'xls',
          'xlsx',
          'ppt',
          'pptx'
        ],
      );

      if (result != null) {
        PlatformFile file = result.files.first;
        await sendFileMessage(result.files.first);
      }
    } catch (e) {
      print("Error picking document: $e");
    }
  }

  Future<void> pickImageFromGallery(OneToOneMessageViewmodel viewModel) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) await sendImageMessage(image);
    } catch (e) {
      print("Error picking image from gallery: $e");
    }
  }

  Future<void> pickImageFromCamera(OneToOneMessageViewmodel viewModel) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);

      if (image != null) await sendImageMessage(image);
    } catch (e) {
      print("Error taking picture: $e");
    }
  }

  Future<void> sendImageMessage(XFile image) async {
    final File file = File(image.path);
    final url = await ChatRoomRepository().uploadFile(file);

    if (url != null) {
      final msg = ChatMessage(
        id: UniqueKey().toString(),
        roomId: roomId,
        sender: senderId ?? "",
        content: '', // content optional for media
        mediaUrl: url,
        type: MessageType.image,
        timestamp: DateTime.now(),
      );

      // log("[Chat Screen] image msg: $msg");

      _messages.add(msg);
      _buildChatItems();
      notifyListeners();
      Future.delayed(Duration(milliseconds: 100), scrollToBottom);

      _chatService.sendMessage(
        roomId: roomId,
        senderId: senderId ?? "",
        content: '',
        type: 'image',
        mediaUrl: url,
      );
    }
  }

  Future<void> sendFileMessage(PlatformFile platformFile) async {
    final File file = File(platformFile.path!);
    final url = await ChatRoomRepository().uploadFile(file);

    if (url != null) {
      final msg = ChatMessage(
        id: UniqueKey().toString(),
        roomId: roomId,
        sender: senderId ?? "",
        content: platformFile.name,
        mediaUrl: url,
        type: MessageType.file,
        timestamp: DateTime.now(),
      );

      _messages.add(msg);
      _buildChatItems();
      notifyListeners();
      Future.delayed(Duration(milliseconds: 100), scrollToBottom);

      _chatService.sendMessage(
        roomId: roomId,
        senderId: senderId ?? "",
        content: platformFile.name,
        type: 'file',
        mediaUrl: url,
      );
    }
  }

  Future<void> openFile(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final lowerUrl = url.toLowerCase();

    // Extract file extension
    final extension = uri.pathSegments.last.split('.').last;

    final officeExtensions = ['doc', 'docx', 'ppt', 'pptx', 'xls', 'xlsx'];
    final googleViewableExtensions = [...officeExtensions, 'txt'];

    try {
      if (googleViewableExtensions.contains(extension)) {
        // Open via Google Docs Viewer
        final gviewUrl = 'https://docs.google.com/gview?embedded=true&url=$url';
        final gviewUri = Uri.parse(gviewUrl);

        if (await canLaunchUrl(gviewUri)) {
          await launchUrl(gviewUri, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not open Google Docs Viewer.';
        }
      } else {
        // Launch with external app (for videos, zip, etc.)
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          throw 'Could not launch file.';
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open file: $e')),
      );
    }
  }

  @override
  void dispose() {
    _chatService.disconnect();
    msgController.dispose();

    super.dispose();
  }

  List<String> getAllExceptFirst(List<String> items) {
    if (items.length <= 1) return [];
    return items.sublist(1);
  }
}
