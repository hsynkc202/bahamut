import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

/// Fotoğraflardan metadata (EXIF) verilerini temizler
class ImageMetadataRemover {
  /// Fotoğraf dosyasından tüm metadata'yı temizler ve yeni bir dosya döndürür
  /// 
  /// [imageFile] - Temizlenecek fotoğraf dosyası
  /// Returns - Metadata'sı temizlenmiş yeni dosya
  static Future<File> removeMetadata(File imageFile) async {
    try {
      // Dosyayı oku
      final Uint8List imageBytes = await imageFile.readAsBytes();
      
      // Image paketi ile decode et
      final img.Image? decodedImage = img.decodeImage(imageBytes);
      
      if (decodedImage == null) {
        // Decode edilemezse orijinal dosyayı döndür
        return imageFile;
      }
      
      // Metadata'sız yeni görüntü oluştur (sadece pixel verileri)
      final img.Image cleanImage = img.Image(
        width: decodedImage.width,
        height: decodedImage.height,
      );
      
      // Pixel verilerini kopyala (metadata olmadan)
      for (int y = 0; y < decodedImage.height; y++) {
        for (int x = 0; x < decodedImage.width; x++) {
          final pixel = decodedImage.getPixel(x, y);
          cleanImage.setPixel(x, y, pixel);
        }
      }
      
      // Geçici dizin al
      final Directory tempDir = await getTemporaryDirectory();
      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final String extension = imageFile.path.split('.').last;
      final String cleanFileName = 'clean_image_$timestamp.$extension';
      final File cleanFile = File('${tempDir.path}/$cleanFileName');
      
      // Temizlenmiş görüntüyü kaydet
      final Uint8List cleanBytes = img.encodeJpg(cleanImage, quality: 90);
      await cleanFile.writeAsBytes(cleanBytes);
      
      return cleanFile;
    } catch (e) {
      // Hata durumunda orijinal dosyayı döndür
      print('Metadata temizleme hatası: $e');
      return imageFile;
    }
  }
  
  /// XFile'dan metadata temizler
  static Future<File> removeMetadataFromXFile(dynamic xFile) async {
    if (xFile is File) {
      return removeMetadata(xFile);
    } else {
      // XFile ise File'a dönüştür
      final File file = File(xFile.path);
      return removeMetadata(file);
    }
  }
}

