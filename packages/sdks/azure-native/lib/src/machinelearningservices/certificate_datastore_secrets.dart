// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datastore certificate secrets.
class const CertificateDatastoreSecrets({
  /// Service principal certificate.
  final pulumi.Input<String?>? certificate,

  /// Enum to determine the datastore secrets type.
  /// Expected value is 'Certificate'.
  required final pulumi.Input<String> secretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'secretsType': secretsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      secretsType: pulumi.decodeInput(map['secretsType'], pulumi.decodeString),
    );
  }
}
