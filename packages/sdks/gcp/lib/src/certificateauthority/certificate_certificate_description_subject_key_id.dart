// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificateDescriptionSubjectKeyId({
  /// The value of the KeyId in lowercase hexadecimal.
  final pulumi.Input<String?>? keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': ?keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
    );
  }
}
