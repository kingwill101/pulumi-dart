// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTestResultConsoleLogDownloadURL.
class const GetTestResultConsoleLogDownloadURLResult({
  /// The download URL.
  final String? downloadUrl,

  /// Expiry date of the download URL.
  final String? expirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadUrl': ?downloadUrl,
      'expirationTime': ?expirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadUrl: pulumi.decodeOptional(
        map['downloadUrl'],
        pulumi.decodeString,
      ),
      expirationTime: pulumi.decodeOptional(
        map['expirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
