import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

class StorageService {
  final String cloudName = "dv26jf8st"; // من Dashboard
  final String apiKey = "153897645732211";
  final String apiSecret = "sjcnmBQ0SjxJX4ksJwJ1mgEhk4w";

  Future<String?> uploadUserImage(String uid, File file) async {
    try {
      final uri = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/upload");

      final fileName = path.basename(file.path);

      // إعداد الـ FormData
      final request = http.MultipartRequest("POST", uri)
        ..fields['upload_preset'] = 'ml_default' // يمكنك إنشاء preset في Dashboard
        ..fields['public_id'] = "users/$uid/profile"
        ..files.add(await http.MultipartFile.fromPath("file", file.path));

      final response = await request.send();

      if (response.statusCode == 200) {
        final respStr = await response.stream.bytesToString();
        final data = json.decode(respStr);
        return data['secure_url']; // هذا رابط الصورة النهائي
      } else {
        print("Failed to upload: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Error uploading image: $e");
      return null;
    }
  }
}
