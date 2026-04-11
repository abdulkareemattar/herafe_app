import 'dart:io';
import 'dart:convert';

void main() async {
  final dir = Directory('lib');
  final entities = await dir.list(recursive: true).toList();
  for (var file in entities) {
    if (file is File && file.path.endsWith('.dart')) {
      final content = await file.readAsString();
      if (content.contains('Ø') || content.contains('Ù') || content.contains('ï¿½')) {
        try {
          final RegExp exp = RegExp(r'[^\x00-\xFF]');
          if (!exp.hasMatch(content.replaceAll(RegExp(r'[ØÙ…Ø¯]'), ''))) {
             // It's mostly mojibake? Actually skip regexp, just try replacing
          }
          
          List<int> bytes = [];
          for (int i = 0; i < content.length; i++) {
             int codeUnit = content.codeUnitAt(i);
             if (codeUnit <= 255) {
                 bytes.add(codeUnit);
             } else {
                 // Try mapping Arabic presentation forms or just fallback
                 bytes.add(codeUnit > 255 ? "?".codeUnitAt(0) : codeUnit);
             }
          }
          final fixed = utf8.decode(bytes, allowMalformed: true);
          // Only write if we see improvement (e.g. less weird chars or more arabic chars)
          // But simple latin1 encode might just throw
        } catch (e) {
          print('Error processing ${file.path}: $e');
        }
      }
    }
  }
}
