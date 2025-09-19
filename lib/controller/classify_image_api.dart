import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UploadApiImage {

  // Method to get the saved API endpoint
  Future<String> _getApiEndpoint() async {
    final prefs = await SharedPreferences.getInstance();
    // Return saved endpoint or default fallback
    return prefs.getString('api_endpoint') ?? 'No End_point avaliable';
  }

  Future<String> uploadImage(Uint8List bytes, String fileName) async {

    String apiUrl = await _getApiEndpoint();
    Uri url = Uri.parse(apiUrl + "/api");
    try {
      var request = http.MultipartRequest("POST", url);
      var myFile = http.MultipartFile(
        "input",
        http.ByteStream.fromBytes(bytes),
        bytes.length,
        filename: fileName,
      );
      request.files.add(myFile);
      final respones = await request.send();
      if (respones.statusCode == 200) {
        var data = await respones.stream.bytesToString();
        var decodedData = jsonDecode(data);
        // var result = decodedData['result'][0];
        var result = decodedData['result'];
        return result;
        // return jsonDecode(data);
      } else {
        return respones.statusCode.toString();
      }
    } catch (e) {
      return "عذر لم يتم تحميل الصورة";
    }
  }


  
  Future<dynamic> uploadImage2(Uint8List bytes, String fileName) async {

    String apiUrl = await _getApiEndpoint();
    Uri url = Uri.parse(apiUrl + "/api");
    try {
      var request = http.MultipartRequest("POST", url);
      var myFile = http.MultipartFile(
        "input",
        http.ByteStream.fromBytes(bytes),
        bytes.length,
        filename: fileName,
      );
      request.files.add(myFile);
      final respones = await request.send();
      if (respones.statusCode == 200) {
        var data = await respones.stream.bytesToString();
        var decodedData = jsonDecode(data);
        var result = decodedData['result'][0];
        return result;
        // return jsonDecode(data);
      } else {
        return 'Request failed with status: ${respones.statusCode}';
      }
    } catch (e) {
      return "Error uploading image: $e";
    }
  }
}
