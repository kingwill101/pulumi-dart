// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKeysZoneSigningKeyDigest({
  /// The base-16 encoded bytes of this digest. Suitable for use in a DS resource record.
  final pulumi.Input<String?>? digest,

  /// Specifies the algorithm used to calculate this digest. Possible values are `sha1`, `sha256` and `sha384`
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': ?digest, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
