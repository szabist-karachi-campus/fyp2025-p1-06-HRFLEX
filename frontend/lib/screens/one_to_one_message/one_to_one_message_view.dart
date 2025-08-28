import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrflex/common/apptheme.dart';
import 'package:hrflex/common/common_widgets.dart';
import 'package:hrflex/common/globalization/globalization_employee.dart';
import 'package:hrflex/common/globalization/globalization_profile.dart';
import 'package:hrflex/models/Employee.dart';
import 'package:hrflex/models/chat_model.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:hrflex/models/profile_all.dart';
import 'package:hrflex/screens/employee/profile/profile_view.dart';
import 'package:hrflex/screens/one_to_one_message/one_to_one_message_viewModel.dart';
import 'package:hrflex/services/chat_socket_service.dart';
import 'package:stacked/stacked.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart'; // Add this import for date formatting

// ignore: must_be_immutable
class OneToOneMessageView extends StatelessWidget {
  ChatRoom room;
  String role;
  OneToOneMessageView(this.room, this.role);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    double appBarHeight = AppBar().preferredSize.height;

    return ViewModelBuilder.reactive(
      viewModelBuilder: () => OneToOneMessageViewmodel(ChatService(), context),
      onViewModelReady: (viewModel) => role == "company"
          ? viewModel.initCompanyMonitoriing(room: room)
          : viewModel.initChat(room: room),
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8FAFC),
          appBar: PreferredSize(
            preferredSize: Size(width, appBarHeight + 10),
            child: _buildCustomAppBar(context, height, viewModel),
          ),
          body: viewModel.isLoading == true
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Column(
                  children: [
                    // Chat Messages Area
                    Expanded(
                        child: viewModel.isLoading == true
                            ? Container()
                            : viewModel.messages.isNotEmpty
                                ? _buildMessagesListWithDates(
                                    context, viewModel)
                                : _buildEmptyState(context)),

                    // Enhanced Input Area
                    role == "company"
                        ? Container()
                        : _buildMessageInputArea(context, viewModel, width),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildCustomAppBar(
      BuildContext context, double height, OneToOneMessageViewmodel viewModel) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              room.participants.length == 2
                  ? Center(
                      child: Text(
                        role == 'company' ? room.name ?? "" : "",
                        // ignore: prefer_const_constructors
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: primaryLinear2,
                          fontFamily: "Urbanist",
                        ),
                      ),
                    )
                  : Container(),
              room.participants.length == 2
                  ? const SizedBox(width: 16)
                  : const SizedBox(),
              Expanded(
                child: Text(
                  // receiver.employeeName,
                  room.isGroup
                      ? room.name ?? "Channel"
                      : viewModel.dmSenderUsser?.overview.name ?? "",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    fontFamily: "Urbanist",
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      List<ProfileAll> EmpProfile = [];
                      if (role != "company") {
                        EmpProfile = viewModel.profiles
                            .where(
                              (element) =>
                                  element.overview.employee_id !=
                                  GlobalizationEmployee.employee!.id,
                            )
                            .toList();
                      }

                      return Container(
                        height: height * 0.4,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.grey.shade50,
                              Colors.white,
                            ],
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(24),
                            topRight: Radius.circular(24),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, -5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Handle bar
                            Container(
                              margin: const EdgeInsets.only(top: 12, bottom: 8),
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            // Header
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.people_outline,
                                    color: Colors.grey.shade600,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Select Profile',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: Colors.grey.shade100,
                            ),
                            // List
                            Expanded(
                              child: ListView.builder(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                itemCount: role == "company"
                                    ? viewModel.profiles.length
                                    : EmpProfile.length,
                                itemBuilder: (context, index) {
                                  final Profile = role == "company"
                                      ? viewModel.profiles[index]
                                      : EmpProfile[index];
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: Colors.grey.shade100,
                                        width: 1.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(16),
                                        onTap: () {
                                          GlobalizationProfile.viewProfile =
                                              Profile;
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProfileView('view')));
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: Row(
                                            children: [
                                              // Profile Image
                                              Container(
                                                height: 56,
                                                width: 56,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Colors.blue.shade100,
                                                      Colors.blue.shade50,
                                                    ],
                                                  ),
                                                  border: Border.all(
                                                    color: Colors.blue.shade100,
                                                    width: 2,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.blue
                                                          .withOpacity(0.1),
                                                      blurRadius: 8,
                                                      offset: const Offset(0, 2),
                                                    ),
                                                  ],
                                                ),
                                                child: ClipOval(
                                                  child: Profile.profile
                                                              .profile_image ==
                                                          ""
                                                      ? Icon(
                                                          Icons.person_outline,
                                                          color: Colors
                                                              .blue.shade400,
                                                          size: 28,
                                                        )
                                                      : Image.network(
                                                          Profile.profile
                                                              .profile_image!,
                                                          fit: BoxFit.cover,
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return Icon(
                                                              Icons
                                                                  .person_outline,
                                                              color: Colors.blue
                                                                  .shade400,
                                                              size: 28,
                                                            );
                                                          },
                                                        ),
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              // Profile Info
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      Profile.overview.name!,
                                                      style: const TextStyle(
                                                        fontSize: 17,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors.black87,
                                                        letterSpacing: -0.2,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      Profile.profile.jobTitle!,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors
                                                            .grey.shade600,
                                                        letterSpacing: -0.1,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Arrow
                                              Container(
                                                padding: const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade50,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  Icons
                                                      .arrow_forward_ios_rounded,
                                                  color: Colors.grey.shade400,
                                                  size: 16,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.more_vert,
                    size: 20,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryLinear1.withOpacity(0.1),
                  primaryLinear1.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(60),
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: 50,
              color: primaryLinear1.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Start a conversation",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
              fontFamily: "Urbanist",
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Send your first message to ${"r"}",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
              fontFamily: "Urbanist",
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: primaryLinear1.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.waving_hand,
                  color: Colors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  "Say Hello",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Urbanist",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesListWithDates(
      BuildContext context, OneToOneMessageViewmodel viewModel) {
    return ListView.builder(
      controller: viewModel.scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: viewModel.getItemCount(),
      itemBuilder: (context, index) {
        final item = viewModel.getItemAt(index);

        log("[Chat Screen Item] $item");

        if (item['type'] == 'date') {
          return _buildDateDivider(item['date']);
        } else {
          ChatMessage message = item['message'];
          final isSentByMe =
              message.sender == GlobalizationEmployee.employee?.id;
          final showAvatar = item['showAvatar'];

          return KeyedSubtree(
            key: ValueKey("${message.timestamp} ${message.sender}"),
            child: _buildEnhancedMessageBubble(
                message, context, isSentByMe, viewModel),
          );
        }
      },
    );
  }

  Widget _buildDateDivider(DateTime date) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey[300],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              _formatDateDivider(date),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
                fontFamily: "Urbanist",
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey[300],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedMessageBubble(
    ChatMessage message,
    BuildContext context,
    bool isSentByMe,
    OneToOneMessageViewmodel viewModel,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment:
            isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Sender profile for received messages
          if (!isSentByMe)
            Container(
              margin: const EdgeInsets.only(right: 8, bottom: 4),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.grey[300],
                backgroundImage: message.senderImgUrl != null &&
                        message.senderImgUrl!.isNotEmpty
                    ? NetworkImage(message.senderImgUrl!)
                    : null,
                child: message.senderImgUrl == null ||
                        message.senderImgUrl!.isEmpty
                    ? Text(
                        message.sender.isNotEmpty
                            ? (message.sender.contains(' ')
                                ? '${message.sender.split(' ')[0][0]}${message.sender.split(' ')[1][0]}'
                                    .toUpperCase()
                                : message.sender[0].toUpperCase())
                            : '?',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Urbanist",
                          color: Colors.grey[600],
                        ),
                      )
                    : null,
              ),
            ),

          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: isSentByMe
                      ? LinearGradient(
                          colors: [
                            primaryLinear1,
                            primaryLinear1.withOpacity(0.8)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isSentByMe ? null : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(20),
                    topRight: const Radius.circular(20),
                    bottomLeft: Radius.circular(isSentByMe ? 20 : 6),
                    bottomRight: Radius.circular(isSentByMe ? 6 : 20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isSentByMe
                          ? primaryLinear1.withOpacity(0.2)
                          : Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMessageContent(
                        message.content,
                        message.type.toString(),
                        isSentByMe,
                        message,
                        viewModel,
                        context),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          _formatTime(message.timestamp.toLocal()),
                          style: TextStyle(
                            fontSize: 11,
                            fontFamily: "Urbanist",
                            color: isSentByMe
                                ? Colors.white.withOpacity(0.8)
                                : Colors.grey[500],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(
      String message,
      String messageType,
      bool isSentByMe,
      ChatMessage chatMessage,
      OneToOneMessageViewmodel viewModel,
      BuildContext context) {
    if (messageType == "MessageType.file" || messageType == "file") {
      return GestureDetector(
        onTap: () {
          // Handle file opening/downloading
          if (chatMessage.mediaUrl != null) {
            viewModel.openFile(context, chatMessage.mediaUrl!);
          }
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSentByMe ? Colors.white.withOpacity(0.2) : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSentByMe
                      ? Colors.white.withOpacity(0.3)
                      : primaryLinear1.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getFileIcon(message), // Get icon based on file extension
                  size: 18,
                  color: isSentByMe ? Colors.white : primaryLinear1,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.isNotEmpty ? message : "File attachment",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSentByMe ? Colors.white : Colors.black87,
                        fontFamily: "Urbanist",
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (chatMessage.mediaUrl != null)
                      Text(
                        "Tap to open",
                        style: TextStyle(
                          fontSize: 12,
                          color: isSentByMe
                              ? Colors.white.withOpacity(0.7)
                              : Colors.grey[600],
                          fontFamily: "Urbanist",
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    } else if (messageType == "MessageType.image" || messageType == "image") {
      return GestureDetector(
        onTap: () {
          // Handle image viewing in full screen
          if (chatMessage.mediaUrl != null) {
            _viewImageFullScreen(context, chatMessage.mediaUrl!);
          }
        },
        child: Container(
          constraints: const BoxConstraints(
            maxHeight: 200,
            maxWidth: 250,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color:
                isSentByMe ? Colors.white.withOpacity(0.2) : Colors.grey[100],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: chatMessage.mediaUrl != null
                ? CachedNetworkImage(
                    imageUrl: chatMessage.mediaUrl!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 150,
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isSentByMe ? Colors.white : primaryLinear1,
                          ),
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 150,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 40,
                              color: isSentByMe
                                  ? Colors.white.withOpacity(0.7)
                                  : Colors.grey[400],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Failed to load image",
                              style: TextStyle(
                                color: isSentByMe
                                    ? Colors.white.withOpacity(0.7)
                                    : Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Container(
                    height: 150,
                    child: Center(
                      child: Icon(
                        Icons.image_rounded,
                        size: 60,
                        color: isSentByMe
                            ? Colors.white.withOpacity(0.7)
                            : Colors.grey[400],
                      ),
                    ),
                  ),
          ),
        ),
      );
    } else {
      // Text message
      return Text(
        message,
        style: TextStyle(
          fontSize: 16,
          fontFamily: "Urbanist",
          color: isSentByMe ? Colors.white : Colors.black87,
          height: 1.4,
          fontWeight: FontWeight.w500,
        ),
      );
    }
  }

  IconData _getFileIcon(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    switch (extension) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'xls':
      case 'xlsx':
        return Icons.table_chart;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow;
      case 'txt':
        return Icons.text_snippet;
      default:
        return Icons.attach_file;
    }
  }

// Helper method to view image in full screen
  void _viewImageFullScreen(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInputArea(
    BuildContext context,
    OneToOneMessageViewmodel viewModel,
    double width,
  ) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            // Enhanced Attachment Button
            GestureDetector(
              onTap: () => _showAttachmentOptions(context, viewModel),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: Colors.grey[600],
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Enhanced Message Input Field
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TextField(
                  controller: viewModel.msgController,
                  keyboardType: TextInputType.multiline,
                  maxLines: null,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: "Urbanist",
                    color: Colors.black87,
                  ),
                  decoration: InputDecoration(
                    hintText: "Type your message...",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Urbanist",
                      color: Colors.grey[400],
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                  ),
                  onChanged: (value) {
                    viewModel.isFocus = value.isNotEmpty;
                    viewModel.notifyListeners();
                  },
                ),
              ),
            ),

            // Enhanced Send Button
            GestureDetector(
              onTap: () => viewModel.sendMessage(viewModel.msgController.text),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: primaryLinear1.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAttachmentOptions(
      BuildContext context, OneToOneMessageViewmodel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Share Content",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontFamily: "Urbanist",
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Choose what you'd like to share",
              style: TextStyle(
                fontSize: 16,
                fontFamily: "Urbanist",
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildEnhancedAttachmentOption(
                  icon: Icons.description_rounded,
                  label: "Document",
                  gradient: [Colors.blue[400]!, Colors.blue[600]!],
                  onTap: () async {
                    Navigator.pop(context);
                    await viewModel.pickDocument(viewModel);
                  },
                ),
                _buildEnhancedAttachmentOption(
                  icon: Icons.photo_library_rounded,
                  label: "Gallery",
                  gradient: [Colors.green[400]!, Colors.green[600]!],
                  onTap: () async {
                    Navigator.pop(context);
                    await viewModel.pickImageFromGallery(viewModel);
                  },
                ),
                _buildEnhancedAttachmentOption(
                  icon: Icons.camera_alt_rounded,
                  label: "Camera",
                  gradient: [Colors.orange[400]!, Colors.orange[600]!],
                  onTap: () async {
                    Navigator.pop(context);
                    await viewModel.pickImageFromCamera(viewModel);
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildEnhancedAttachmentOption({
    required IconData icon,
    required String label,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: gradient[0].withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontFamily: "Urbanist",
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime? timestamp) {
    if (timestamp == null) return "";

    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return "${timestamp.day}/${timestamp.month}/${timestamp.year}";
    } else {
      final hour = timestamp.hour > 12 ? timestamp.hour - 12 : timestamp.hour;
      final amPm = timestamp.hour >= 12 ? "PM" : "AM";
      final displayHour = hour == 0 ? 12 : hour;
      return "$displayHour:${timestamp.minute.toString().padLeft(2, '0')} $amPm";
    }
  }

  String _formatDateDivider(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return "Today";
    } else if (messageDate == yesterday) {
      return "Yesterday";
    } else {
      return DateFormat('d MMMM yyyy').format(date);
    }
  }
}
