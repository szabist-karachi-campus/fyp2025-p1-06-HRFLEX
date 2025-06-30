import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:hrflex/models/chat_model.dart';
import 'package:hrflex/models/chat_room.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ChatRoomRepository {
  final String? _baseurl = dotenv.env['BASEURL'];

  Future<ChatRoom> createRoom({
    required List<String> participantIds,
    required String companyId,
    required String creatorId,
    required bool isGroup,
    String? name,
  }) async {
    final uri = Uri.parse("$_baseurl/chatrooms/create");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "participantIds": participantIds,
        "company_id": companyId,
        "creatorId": creatorId,
        "isGroup": isGroup,
        "name": isGroup ? name : null,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return ChatRoom.fromJson(data);
    } else {
      throw Exception('Failed to create chat room: ${response.body}');
    }
  }

  Future<List<ChatMessage>> fetchMessages(String roomId) async {
    try {
      final uri = Uri.parse("$_baseurl/chatrooms/$roomId/fetchMessages");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        log(response.body);

        return data.map((json) => ChatMessage.fromJson(json)).toList();
      } else {
        throw Exception("Failed to fetch messages: ${response.statusCode}");
      }
    } catch (e) {
      print('Error fetching messages: $e');
      rethrow;
    }
  }

  Future<String?> uploadFile(File file) async {
    final uri = Uri.parse('$_baseurl/media/upload');

    final request = http.MultipartRequest('POST', uri)
      ..headers['Content-Type'] = 'multipart/form-data'
      ..files.add(await http.MultipartFile.fromPath('mediaUrl', file.path));

    final response = await request.send();
    log("[File Send] $response");
    if (response.statusCode == 200) {
      final res = await response.stream.bytesToString();
      final jsonData = jsonDecode(res);
      return jsonData['url'];
    } else {
      print("Upload failed:  body: ${response}");
      return null;
    }
  }

  Future<List<ChatRoom>> fetchChatRoomsByCompanyAndUser({
    required String companyId,
    required String userId,
  }) async {
    try {
      final uri = Uri.parse(
          "$_baseurl/chatrooms/filterByCompanyAndUser?companyId=$companyId&userId=$userId");

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => ChatRoom.fromJson(json)).toList();
      } else {
        throw Exception("Failed to fetch chat rooms: ${response.statusCode}");
      }
    } catch (e) {
      print('Error fetching chat rooms: $e');
      rethrow;
    }
  }

  Future<List<ChatRoom>> getAllRoomsForModerator(String companyId) async {
    final url =
        Uri.parse('$_baseurl/chatrooms/getAllRoomsForModerator/$companyId');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        final List<ChatRoom> rooms =
            jsonData.map((json) => ChatRoom.fromJson(json)).toList();
        return rooms;
      } else {
        print('Failed to load rooms. Status: ${response.statusCode}');
        throw Exception("Failed to fetch chat rooms: ${response.statusCode}");
      }
    } catch (e) {
      print('Error fetching rooms: $e');
      throw Exception("Failed to fetch chat rooms: ${e}");
    }
  }

  Future<ChatRoom?> getChatRoomById(String roomId) async {
    final url = Uri.parse('$_baseurl/chatrooms/getChatRoomById/$roomId');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ChatRoom.fromJson(data);
      } else {
        print('Failed to fetch room: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception while fetching room: $e');
      return null;
    }
  }
}
