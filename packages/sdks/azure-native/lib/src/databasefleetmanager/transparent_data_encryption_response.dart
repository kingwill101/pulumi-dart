// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Transparent Data Encryption properties.
class const TransparentDataEncryptionResponse({
  /// Enable key auto rotation
  final pulumi.Input<bool?>? enableAutoRotation,

  /// Customer Managed Key (CMK) Uri.
  final pulumi.Input<String?>? keyUri,

  /// Additional Keys
  final pulumi.Input<List<String>?>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAutoRotation': ?enableAutoRotation,
      'keyUri': ?keyUri,
      'keys': ?keys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAutoRotation: pulumi.decodeOptionalInput(
        map['enableAutoRotation'],
        pulumi.decodeBool,
      ),
      keyUri: pulumi.decodeOptionalInput(map['keyUri'], pulumi.decodeString),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
