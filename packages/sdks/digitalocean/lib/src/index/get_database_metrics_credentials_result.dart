// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseMetricsCredentials.
class const GetDatabaseMetricsCredentialsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The password for accessing database metrics. This is marked as sensitive.
  final String? password,

  /// The username for accessing database metrics.
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'password': ?password,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
