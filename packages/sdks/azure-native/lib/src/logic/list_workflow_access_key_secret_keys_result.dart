// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkflowAccessKeySecretKeys.
class const ListWorkflowAccessKeySecretKeysResult({
  /// Gets the primary secret key.
  final String? primarySecretKey,

  /// Gets the secondary secret key.
  final String? secondarySecretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primarySecretKey': ?primarySecretKey,
      'secondarySecretKey': ?secondarySecretKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primarySecretKey: pulumi.decodeOptional(
        map['primarySecretKey'],
        pulumi.decodeString,
      ),
      secondarySecretKey: pulumi.decodeOptional(
        map['secondarySecretKey'],
        pulumi.decodeString,
      ),
    );
  }
}
