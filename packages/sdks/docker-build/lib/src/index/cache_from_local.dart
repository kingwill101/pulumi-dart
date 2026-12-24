// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheFromLocal({
  /// Digest of manifest to import.
  final pulumi.Input<String?>? digest,

  /// Path of the local directory where cache gets imported from.
  required final pulumi.Input<String> src,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': ?digest, 'src': src};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      src: pulumi.decodeInput(map['src'], pulumi.decodeString),
    );
  }
}
