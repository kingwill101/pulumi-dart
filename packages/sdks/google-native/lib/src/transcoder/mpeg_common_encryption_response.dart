// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for MPEG Common Encryption (MPEG-CENC).
class const MpegCommonEncryptionResponse({
  /// Specify the encryption scheme. Supported encryption schemes: - `cenc` - `cbcs`
  required final pulumi.Input<String> scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheme': scheme};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString));
  }
}
