// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Using raw keys is prone to security risks due to accidentally leaking the key. Choose another type of key if possible.
class const GooglePrivacyDlpV2UnwrappedCryptoKeyResponse({
  /// A 128/192/256 bit key.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(key: pulumi.decodeInput(map['key'], pulumi.decodeString));
  }
}
