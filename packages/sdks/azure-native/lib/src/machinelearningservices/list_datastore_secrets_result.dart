// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listDatastoreSecrets.
class const ListDatastoreSecretsResult({
  /// [Required] Credential type used to authentication with storage.
  final String? secretsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretsType': ?secretsType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretsType: pulumi.decodeOptional(
        map['secretsType'],
        pulumi.decodeString,
      ),
    );
  }
}
