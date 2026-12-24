// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listNotificationHubKeys.
class const ListNotificationHubKeysResult({
  /// Gets or sets keyName of the created AuthorizationRule
  final String? keyName,

  /// Gets or sets primaryConnectionString of the AuthorizationRule.
  final String? primaryConnectionString,

  /// Gets or sets primaryKey of the created AuthorizationRule.
  final String? primaryKey,

  /// Gets or sets secondaryConnectionString of the created
  /// AuthorizationRule
  final String? secondaryConnectionString,

  /// Gets or sets secondaryKey of the created AuthorizationRule
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
