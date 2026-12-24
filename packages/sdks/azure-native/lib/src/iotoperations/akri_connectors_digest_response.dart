// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsDigest properties.
class const AkriConnectorsDigestResponse({
  /// The digest of the image.
  required final pulumi.Input<String> digest,

  /// AkriConnectorsTagDigestType values.
  /// Expected value is 'Digest'.
  required final pulumi.Input<String> tagDigestType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': digest, 'tagDigestType': tagDigestType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeInput(map['digest'], pulumi.decodeString),
      tagDigestType: pulumi.decodeInput(
        map['tagDigestType'],
        pulumi.decodeString,
      ),
    );
  }
}
