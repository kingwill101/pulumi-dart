// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a hash object for use in Materials and Products.
class const ArtifactHashes({final pulumi.Input<String?>? sha256}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sha256': ?sha256};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sha256: pulumi.decodeOptionalInput(map['sha256'], pulumi.decodeString),
    );
  }
}
