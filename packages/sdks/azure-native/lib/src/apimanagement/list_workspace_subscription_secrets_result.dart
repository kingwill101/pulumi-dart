// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWorkspaceSubscriptionSecrets.
class const ListWorkspaceSubscriptionSecretsResult({
  /// Subscription primary key.
  final String? primaryKey,

  /// Subscription secondary key.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryKey': ?primaryKey,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
