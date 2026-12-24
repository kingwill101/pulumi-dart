// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datastore account key secrets.
class const AccountKeyDatastoreSecrets({
  /// Storage account key.
  final pulumi.Input<String?>? key,

  /// Enum to determine the datastore secrets type.
  /// Expected value is 'AccountKey'.
  required final pulumi.Input<String> secretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'secretsType': secretsType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      secretsType: pulumi.decodeInput(map['secretsType'], pulumi.decodeString),
    );
  }
}
