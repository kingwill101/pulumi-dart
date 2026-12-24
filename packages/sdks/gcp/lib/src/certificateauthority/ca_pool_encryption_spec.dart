// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CaPoolEncryptionSpec({
  /// The resource name for an existing Cloud KMS key in the format
  /// `projects/*/locations/*/keyRings/*/cryptoKeys/*`.
  final pulumi.Input<String?>? cloudKmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudKmsKey': ?cloudKmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudKmsKey: pulumi.decodeOptionalInput(
        map['cloudKmsKey'],
        pulumi.decodeString,
      ),
    );
  }
}
