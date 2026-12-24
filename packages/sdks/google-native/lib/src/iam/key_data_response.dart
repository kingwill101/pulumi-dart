// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a public key data along with its format.
class const KeyDataResponse({
  /// The format of the key.
  required final pulumi.Input<String> format,

  /// The key data. The format of the key is represented by the format field.
  required final pulumi.Input<String> key,

  /// The specifications for the key.
  required final pulumi.Input<String> keySpec,

  /// Latest timestamp when this key is valid. Attempts to use this key after this time will fail. Only present if the key data represents a X.509 certificate.
  required final pulumi.Input<String> notAfterTime,

  /// Earliest timestamp when this key is valid. Attempts to use this key before this time will fail. Only present if the key data represents a X.509 certificate.
  required final pulumi.Input<String> notBeforeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': format,
      'key': key,
      'keySpec': keySpec,
      'notAfterTime': notAfterTime,
      'notBeforeTime': notBeforeTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      keySpec: pulumi.decodeInput(map['keySpec'], pulumi.decodeString),
      notAfterTime: pulumi.decodeInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
    );
  }
}
