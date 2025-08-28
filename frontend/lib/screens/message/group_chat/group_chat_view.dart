// import 'dart:developer';

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:hrflex/common/apptheme.dart';
// import 'package:hrflex/common/common_widgets.dart';
// import 'package:hrflex/common/globalization/globalization_employee.dart';
// import 'package:hrflex/models/Employee.dart';
// import 'package:hrflex/models/chat_model.dart';
// import 'package:hrflex/models/chat_room.dart';
// import 'package:hrflex/screens/group_chat/group_chat_viewModel.dart';
// import 'package:hrflex/services/chat_socket_service.dart';
// import 'package:stacked/stacked.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';

// // ignore: must_be_immutable
// class GroupChatView extends StatelessWidget {
//   ChatRoom room;
//   List<Empoloyee> groupMembers;
//   String groupName;
//   String? groupImage;

//   GroupChatView({
//     required this.room,
//     required this.groupMembers,
//     required this.groupName,
//     this.groupImage,
//   });

//   @override
//   Widget build(BuildContext context) {
//     double height = MediaQuery.of(context).size.height;
//     double width = MediaQuery.of(context).size.width;
//     double appBarHeight = AppBar().preferredSize.height;

//     return ViewModelBuilder.reactive(
//       viewModelBuilder: () => GroupChatViewmodel(ChatService(), context),
//       onViewModelReady: (viewModel) => viewModel.initGroupChat(
//         roomId: room.id,
//         groupMembers: groupMembers,
//       ),
//       builder: (context, viewModel, child) {
//         return Scaffold(
//           backgroundColor: const Color(0xFFF8FAFC),
//           appBar: PreferredSize(
//             preferredSize: Size(width, appBarHeight + 10),
//             child: _buildCustomAppBar(context, viewModel),
//           ),
//           body: Column(
//             children: [
//               // Chat Messages Area
//               Expanded(
//                 child: viewModel.isLoading == true
//                     ? Container()
//                     : viewModel.messages.isEmpty
//                         ? _buildEmptyState(context)
//                         : _buildMessagesListWithDates(context, viewModel),
//               ),

//               // Enhanced Input Area
//               _buildMessageInputArea(context, viewModel, width),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCustomAppBar(
//       BuildContext context, GroupChatViewmodel viewModel) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 12,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           child: Row(
//             children: [
//               GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(
//                     Icons.arrow_back_ios_new,
//                     size: 18,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 16),

//               // Group Avatar
//               Container(
//                 width: 48,
//                 height: 48,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: primaryLinear1.withOpacity(0.3),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: groupImage != null
//                     ? ClipRRect(
//                         borderRadius: BorderRadius.circular(16),
//                         child: CachedNetworkImage(
//                           imageUrl: groupImage!,
//                           fit: BoxFit.cover,
//                           placeholder: (context, url) => Center(
//                             child: Icon(
//                               Icons.group,
//                               color: Colors.white,
//                               size: 24,
//                             ),
//                           ),
//                           errorWidget: (context, url, error) => Center(
//                             child: Icon(
//                               Icons.group,
//                               color: Colors.white,
//                               size: 24,
//                             ),
//                           ),
//                         ),
//                       )
//                     : Center(
//                         child: Icon(
//                           Icons.group,
//                           color: Colors.white,
//                           size: 24,
//                         ),
//                       ),
//               ),
//               const SizedBox(width: 16),

//               // Group Info
//               Expanded(
//                 child: GestureDetector(
//                   onTap: () => _showGroupInfo(context, viewModel),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         groupName,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                           fontFamily: "Urbanist",
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       Text(
//                         "${groupMembers.length} members",
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey[600],
//                           fontFamily: "Urbanist",
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // More Options
//               GestureDetector(
//                 onTap: () => _showGroupOptions(context, viewModel),
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(
//                     Icons.more_vert,
//                     size: 20,
//                     color: Colors.black54,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             width: 120,
//             height: 120,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   primaryLinear1.withOpacity(0.1),
//                   primaryLinear1.withOpacity(0.05),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(60),
//             ),
//             child: Icon(
//               Icons.group_outlined,
//               size: 50,
//               color: primaryLinear1.withOpacity(0.6),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             "Welcome to the group!",
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.w700,
//               color: Colors.grey[800],
//               fontFamily: "Urbanist",
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             "Start chatting with ${groupMembers.length} members",
//             style: TextStyle(
//               fontSize: 16,
//               color: Colors.grey[500],
//               fontFamily: "Urbanist",
//             ),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 32),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
//               ),
//               borderRadius: BorderRadius.circular(25),
//               boxShadow: [
//                 BoxShadow(
//                   color: primaryLinear1.withOpacity(0.3),
//                   blurRadius: 12,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: const Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   Icons.waving_hand,
//                   color: Colors.white,
//                   size: 18,
//                 ),
//                 SizedBox(width: 8),
//                 Text(
//                   "Say Hello to Everyone",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: "Urbanist",
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessagesListWithDates(
//       BuildContext context, GroupChatViewmodel viewModel) {
//     return ListView.builder(
//       controller: viewModel.scrollController,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       itemCount: viewModel.getItemCount(),
//       itemBuilder: (context, index) {
//         final item = viewModel.getItemAt(index);

//         log("[Group Chat Screen Item] $item");

//         if (item['type'] == 'date') {
//           return _buildDateDivider(item['date']);
//         } else {
//           ChatMessage message = item['message'];
//           final isSentByMe =
//               message.sender == GlobalizationEmployee.employee?.id;
//           final showAvatar = item['showAvatar'];
//           final senderInfo = viewModel.getSenderInfo(message.sender);

//           return KeyedSubtree(
//             key: ValueKey("${message.timestamp} ${message.sender}"),
//             child: _buildEnhancedMessageBubble(message, context, isSentByMe,
//                 showAvatar, senderInfo, viewModel),
//           );
//         }
//       },
//     );
//   }

//   Widget _buildDateDivider(DateTime date) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 16),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 1,
//               color: Colors.grey[300],
//             ),
//           ),
//           Container(
//             margin: const EdgeInsets.symmetric(horizontal: 16),
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: Colors.grey[300]!),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.05),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Text(
//               _formatDateDivider(date),
//               style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey[600],
//                 fontFamily: "Urbanist",
//               ),
//             ),
//           ),
//           Expanded(
//             child: Container(
//               height: 1,
//               color: Colors.grey[300],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildEnhancedMessageBubble(
//     ChatMessage message,
//     BuildContext context,
//     bool isSentByMe,
//     bool showAvatar,
//     Map<String, String> senderInfo,
//     GroupChatViewmodel viewModel,
//   ) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       child: Row(
//         mainAxisAlignment:
//             isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           // Avatar for received messages
//           if (!isSentByMe && showAvatar)
//             Container(
//               width: 32,
//               height: 32,
//               margin: const EdgeInsets.only(right: 8, bottom: 4),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Center(
//                 child: Text(
//                   senderInfo['initial'] ?? '?',
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                     fontFamily: "Urbanist",
//                   ),
//                 ),
//               ),
//             )
//           else if (!isSentByMe)
//             const SizedBox(width: 40), // Space for alignment

//           Flexible(
//             child: Container(
//               constraints: BoxConstraints(
//                 maxWidth: MediaQuery.of(context).size.width * 0.75,
//               ),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 12,
//                 ),
//                 decoration: BoxDecoration(
//                   gradient: isSentByMe
//                       ? LinearGradient(
//                           colors: [
//                             primaryLinear1,
//                             primaryLinear1.withOpacity(0.8)
//                           ],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         )
//                       : null,
//                   color: isSentByMe ? null : Colors.white,
//                   borderRadius: BorderRadius.only(
//                     topLeft: const Radius.circular(20),
//                     topRight: const Radius.circular(20),
//                     bottomLeft: Radius.circular(isSentByMe ? 20 : 6),
//                     bottomRight: Radius.circular(isSentByMe ? 6 : 20),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: isSentByMe
//                           ? primaryLinear1.withOpacity(0.2)
//                           : Colors.black.withOpacity(0.08),
//                       blurRadius: 12,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Sender name for group messages (only for received messages)
//                     if (!isSentByMe && showAvatar)
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 4),
//                         child: Text(
//                           senderInfo['name'] ?? 'Unknown',
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                             color: primaryLinear1,
//                             fontFamily: "Urbanist",
//                           ),
//                         ),
//                       ),

//                     _buildMessageContent(
//                         message.content,
//                         message.type.toString(),
//                         isSentByMe,
//                         message,
//                         viewModel,
//                         context),
//                     const SizedBox(height: 6),
//                     Row(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           _formatTime(message.timestamp.toLocal()),
//                           style: TextStyle(
//                             fontSize: 11,
//                             fontFamily: "Urbanist",
//                             color: isSentByMe
//                                 ? Colors.white.withOpacity(0.8)
//                                 : Colors.grey[500],
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessageContent(
//       String message,
//       String messageType,
//       bool isSentByMe,
//       ChatMessage chatMessage,
//       GroupChatViewmodel viewModel,
//       BuildContext context) {
//     if (messageType == "MessageType.file" || messageType == "file") {
//       return GestureDetector(
//         onTap: () {
//           if (chatMessage.mediaUrl != null) {
//             viewModel.openFile(context, chatMessage.mediaUrl!);
//           }
//         },
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: isSentByMe ? Colors.white.withOpacity(0.2) : Colors.grey[50],
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: isSentByMe
//                       ? Colors.white.withOpacity(0.3)
//                       : primaryLinear1.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Icon(
//                   _getFileIcon(message),
//                   size: 18,
//                   color: isSentByMe ? Colors.white : primaryLinear1,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       message.isNotEmpty ? message : "File attachment",
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: isSentByMe ? Colors.white : Colors.black87,
//                         fontFamily: "Urbanist",
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (chatMessage.mediaUrl != null)
//                       Text(
//                         "Tap to open",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: isSentByMe
//                               ? Colors.white.withOpacity(0.7)
//                               : Colors.grey[600],
//                           fontFamily: "Urbanist",
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     } else if (messageType == "MessageType.image" || messageType == "image") {
//       return GestureDetector(
//         onTap: () {
//           if (chatMessage.mediaUrl != null) {
//             _viewImageFullScreen(context, chatMessage.mediaUrl!);
//           }
//         },
//         child: Container(
//           constraints: const BoxConstraints(
//             maxHeight: 200,
//             maxWidth: 250,
//           ),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             color:
//                 isSentByMe ? Colors.white.withOpacity(0.2) : Colors.grey[100],
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: chatMessage.mediaUrl != null
//                 ? CachedNetworkImage(
//                     imageUrl: chatMessage.mediaUrl!,
//                     fit: BoxFit.cover,
//                     placeholder: (context, url) => Container(
//                       height: 150,
//                       child: Center(
//                         child: CircularProgressIndicator(
//                           valueColor: AlwaysStoppedAnimation<Color>(
//                             isSentByMe ? Colors.white : primaryLinear1,
//                           ),
//                         ),
//                       ),
//                     ),
//                     errorWidget: (context, url, error) => Container(
//                       height: 150,
//                       child: Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons.error_outline,
//                               size: 40,
//                               color: isSentByMe
//                                   ? Colors.white.withOpacity(0.7)
//                                   : Colors.grey[400],
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               "Failed to load image",
//                               style: TextStyle(
//                                 color: isSentByMe
//                                     ? Colors.white.withOpacity(0.7)
//                                     : Colors.grey[600],
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   )
//                 : Container(
//                     height: 150,
//                     child: Center(
//                       child: Icon(
//                         Icons.image_rounded,
//                         size: 60,
//                         color: isSentByMe
//                             ? Colors.white.withOpacity(0.7)
//                             : Colors.grey[400],
//                       ),
//                     ),
//                   ),
//           ),
//         ),
//       );
//     } else {
//       // Text message
//       return Text(
//         message,
//         style: TextStyle(
//           fontSize: 16,
//           fontFamily: "Urbanist",
//           color: isSentByMe ? Colors.white : Colors.black87,
//           height: 1.4,
//           fontWeight: FontWeight.w500,
//         ),
//       );
//     }
//   }

//   IconData _getFileIcon(String fileName) {
//     final extension = fileName.split('.').last.toLowerCase();
//     switch (extension) {
//       case 'pdf':
//         return Icons.picture_as_pdf;
//       case 'doc':
//       case 'docx':
//         return Icons.description;
//       case 'xls':
//       case 'xlsx':
//         return Icons.table_chart;
//       case 'ppt':
//       case 'pptx':
//         return Icons.slideshow;
//       case 'txt':
//         return Icons.text_snippet;
//       default:
//         return Icons.attach_file;
//     }
//   }

//   void _viewImageFullScreen(BuildContext context, String imageUrl) {
//     showDialog(
//       context: context,
//       builder: (context) => Dialog(
//         backgroundColor: Colors.black,
//         child: Stack(
//           children: [
//             Center(
//               child: InteractiveViewer(
//                 child: Image.network(
//                   imageUrl,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 40,
//               right: 20,
//               child: GestureDetector(
//                 onTap: () => Navigator.pop(context),
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.black54,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: const Icon(
//                     Icons.close,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildMessageInputArea(
//     BuildContext context,
//     GroupChatViewmodel viewModel,
//     double width,
//   ) {
//     return Container(
//       margin: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//         child: Row(
//           children: [
//             // Enhanced Attachment Button
//             GestureDetector(
//               onTap: () => _showAttachmentOptions(context, viewModel),
//               child: Container(
//                 width: 44,
//                 height: 44,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[100],
//                   borderRadius: BorderRadius.circular(22),
//                 ),
//                 child: Icon(
//                   Icons.add_rounded,
//                   color: Colors.grey[600],
//                   size: 24,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 12),

//             // Enhanced Message Input Field
//             Expanded(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                 child: TextField(
//                   controller: viewModel.msgController,
//                   keyboardType: TextInputType.multiline,
//                   maxLines: null,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     fontFamily: "Urbanist",
//                     color: Colors.black87,
//                   ),
//                   decoration: InputDecoration(
//                     hintText: "Message ${groupMembers.length} members...",
//                     hintStyle: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       fontFamily: "Urbanist",
//                       color: Colors.grey[400],
//                     ),
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(
//                       vertical: 12,
//                       horizontal: 8,
//                     ),
//                   ),
//                   onChanged: (value) {
//                     viewModel.isFocus = value.isNotEmpty;
//                     viewModel.notifyListeners();
//                   },
//                 ),
//               ),
//             ),

//             // Enhanced Send Button
//             GestureDetector(
//               onTap: () => viewModel.sendMessage(viewModel.msgController.text),
//               child: Container(
//                 width: 44,
//                 height: 44,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [primaryLinear1, primaryLinear1.withOpacity(0.8)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(22),
//                   boxShadow: [
//                     BoxShadow(
//                       color: primaryLinear1.withOpacity(0.3),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: const Icon(
//                   Icons.send_rounded,
//                   color: Colors.white,
//                   size: 20,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _showAttachmentOptions(
//       BuildContext context, GroupChatViewmodel viewModel) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (context) => Container(
//         padding: const EdgeInsets.all(24),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(28),
//             topRight: Radius.circular(28),
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 48,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               "Share Content",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w700,
//                 fontFamily: "Urbanist",
//                 color: Colors.black87,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Choose what you'd like to share with the group",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontFamily: "Urbanist",
//                 color: Colors.grey[600],
//               ),
//             ),
//             const SizedBox(height: 32),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildEnhancedAttachmentOption(
//                   icon: Icons.description_rounded,
//                   label: "Document",
//                   gradient: [Colors.blue[400]!, Colors.blue[600]!],
//                   onTap: () async {
//                     Navigator.pop(context);
//                     await viewModel.pickDocument(viewModel);
//                   },
//                 ),
//                 _buildEnhancedAttachmentOption(
//                   icon: Icons.photo_library_rounded,
//                   label: "Gallery",
//                   gradient: [Colors.green[400]!, Colors.green[600]!],
//                   onTap: () async {
//                     Navigator.pop(context);
//                     await viewModel.pickImageFromGallery(viewModel);
//                   },
//                 ),
//                 _buildEnhancedAttachmentOption(
//                   icon: Icons.camera_alt_rounded,
//                   label: "Camera",
//                   gradient: [Colors.orange[400]!, Colors.orange[600]!],
//                   onTap: () async {
//                     Navigator.pop(context);
//                     await viewModel.pickImageFromCamera(viewModel);
//                   },
//                 ),
//               ],
//             ),
//             const SizedBox(height: 32),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEnhancedAttachmentOption({
//     required IconData icon,
//     required String label,
//     required List<Color> gradient,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             width: 72,
//             height: 72,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: gradient,
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: gradient[0].withOpacity(0.3),
//                   blurRadius: 12,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Icon(
//               icon,
//               color: Colors.white,
//               size: 32,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 15,
//               fontFamily: "Urbanist",
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatTime(DateTime? timestamp) {
//     if (timestamp == null) return "";

//     final now = DateTime.now();
//     final difference = now.difference(timestamp);

//     if (difference.inDays > 0) {
//       return "${timestamp.day}/${timestamp.month}/${timestamp.year}";
//     } else {
//       final hour = timestamp.hour > 12 ? timestamp.hour - 12 : timestamp.hour;
//       final amPm = timestamp.hour >= 12 ? "PM" : "AM";
//       final displayHour = hour == 0 ? 12 : hour;
//       return "$displayHour:${timestamp.minute.toString().padLeft(2, '0')} $amPm";
//     }
//   }

//   String _formatDateDivider(DateTime date) {
//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);
//     final yesterday = today.subtract(const Duration(days: 1));
//     final messageDate = DateTime(date.year, date.month, date.day);

//     if (messageDate == today) {
//       return "Today";
//     } else if (messageDate == yesterday) {
//       return "Yesterday";
//     } else {
//       return DateFormat('d MMMM yyyy').format(date);
//     }
//   }
// }
