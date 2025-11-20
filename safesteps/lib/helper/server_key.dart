import 'dart:developer';

import 'package:googleapis_auth/auth_io.dart';

class GetServerKey {
  Future<String> getServerKeyToken() async {
    try {
      final scopes = [
        'https://www.googleapis.com/auth/userinfo.email',
        'https://www.googleapis.com/auth/firebase.database',
        'https://www.googleapis.com/auth/firebase.messaging',
      ];

      final client = await clientViaServiceAccount(
        ServiceAccountCredentials.fromJson({
          "type": "service_account",
          "project_id": "safesteps-32a99",
          "private_key_id": "976f4479e787bf28f9a8bb0d0bc2215dc909ad8f",
          "private_key":
              "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQClhGEl2DnpoKbS\nPCofh/CLGSrUr2SSPi1zDDJrA+jQVbT+onTpE/5obotGMP/SLfRXmpgkXzNp+I1V\nOHoAqZ1hePoUPUSurNDN91Cj0Wy0OIuiKSp6yud90H4JmPF+ljTgUvHL8VqYubPf\ndPQUMK15S03X4AL0a2TjYCNoyMqv4o3avrZcRYh1UiAbqwwM1uUwR4gOwEBzc8Bn\niFFPsli8iWpJybTRzjsNlMSPVRuoVJs2Tzk2/3vmyjDZ0qwOS1VawfGQsXVI2RGw\nPpuj1Ky2OlmKW7J9wrZJg43QdWueU1Lw/1+S5zZfy/+2dUrKut9/WItjRvZBcENb\nd2ir8ef5AgMBAAECggEAA17PNZySDVJSo0xLVUoI2WRBTYRmyV2Pwlx4uFojhv5/\nyYGYXNil4Q2DM4Iy6145MAF7YJ45p0pC4n3caiAKDt6ORRQ8TkxBkjgbgcJ1crQG\nD97DuS1hilvQ/TQKktfPKtQ1jUAUZrC9W2r/v1uAZMxmQOOUW9LGAqVGA0+3ZN5x\nPYytWPeBlm9+HYbhV7AeWZdVcZQ3PqEJDBsoFi8IkDXXgLSE3YuvltD260SfbOad\nxAPwG1MCPkv6vW3FgI3P5MHZ7c5p9KlddE9fz4+724+TjWNDQ1CE8zsj9hhBCp2X\nDNi7ojBGx/cfDNgJZm6soj33eYb+/glcLFoJYp5MSwKBgQDXxR3GL+u20cTaXC8q\n4+Uj9w4WU4Mmu3I6rVe8qjO7BqlsvUwDmyk3afOE9V8Jzfg3xuacH4w22jA81j6o\nP8/y1mqb8du5JaUriCNxxswCG5R+iuBMTKZI09bKUV2qtydLx6vDHONobM+QKs3x\nlWHuc8ZYYzf779rsYkVQcjkTWwKBgQDEYKad8g/bbvl0vjzjQctJAB58M/dnP6xp\nNo3GK3df/VnDUZgmy03+E1yfkZvGjehk2ULMnZ1dKVVduyjLP+Pxg7f7bdoYxyhd\n7Bh0ZwxsM74Zu+WMo601x8L6svErTIexIwmp54A2pKQwoZoQs6eUgJHGIvpBk/xQ\nN/r+TGP2OwKBgDBVttLDv2Dn4torlmFcReNln6E+uf1+NhuQ4zufQRFfb6qtSQ7x\nvizsriGVueF/Y2BTTSuiIY3UGMQ4FjcofFPg1mbyqg7ysOpsh8wgBWlfdkdWouJU\ntVdRJSeTTJFGkCX4p7CAkyy8W07nV9ULarG4+7CnIU5tr7QOW4qm28RLAoGAAhtD\nTkhtcR4koOL1hj6LbrIIoa5xBfOB5vMF3E1VD3uJPfYfGrNtl78fbDrEoAGfr41B\nES7TpE8wMjwyuNNrn4iZLaJFB6UDQtaogH8me/amIGKKmNKcpgoJhmTq/1rnzbeh\nf+gS0QM9G6RwIaO7tXUXmzd+1bs/pqCjGZ06KUcCgYEA08ahprwEY871j9/o3pSN\ngbkFyLqWeCGYPtRulAf8q9s9osIiJwftuDVENp5mEGt+AbE938CeVdXfdpa76fbt\nuFDxE3qcF3fcCDY/inrtWFqPviYKyOyffTmQ9nemjUHQqkXYCfMNkz9B8xOXlxrd\nPKKYH8M4saocCqvgl8q+yQA=\n-----END PRIVATE KEY-----\n",
          "client_email":
              "firebase-adminsdk-tavzi@safesteps-32a99.iam.gserviceaccount.com",
          "client_id": "114341077606444156177",
          "auth_uri": "https://accounts.google.com/o/oauth2/auth",
          "token_uri": "https://oauth2.googleapis.com/token",
          "auth_provider_x509_cert_url":
              "https://www.googleapis.com/oauth2/v1/certs",
          "client_x509_cert_url":
              "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-tavzi%40safesteps-32a99.iam.gserviceaccount.com",
          "universe_domain": "googleapis.com"
        }),
        scopes,
      );
      final accessServerKey = client.credentials.accessToken.data;
      return accessServerKey;
    } catch (e) {
      log('Error while getting server key');
      throw Exception('Error while getting server key');
    }
  }
}
