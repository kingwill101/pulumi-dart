// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datastore SAS secrets.
class const SasDatastoreSecrets({
  /// Storage container SAS token.
  final pulumi.Input<String?>? sasToken,

  /// Enum to determine the datastore secrets type.
  /// Expected value is 'Sas'.
  required final pulumi.Input<String> secretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasToken': ?sasToken, 'secretsType': secretsType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      secretsType: pulumi.decodeInput(map['secretsType'], pulumi.decodeString),
    );
  }
}
