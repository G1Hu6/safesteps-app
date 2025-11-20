import 'dart:developer';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService(Supabase.instance.client);
});

class StorageService {
  final SupabaseClient _client;

  StorageService(this._client);

  Future<String> uploadFile({
    required File file,
    required String bucketName,
    required String storagePath,
  }) async {


    await _client.storage.from(bucketName).upload(
      storagePath,
      file,
    );
    log("FILE uploaded");
    return _client.storage.from(bucketName).getPublicUrl(storagePath);
  }
  
  String getPublicUrl(String bucketName, String path) {
    return _client.storage.from(bucketName).getPublicUrl(path);
  }
}