// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listHybridConnectionKeys.
class const ListHybridConnectionKeysResult({
  /// A string that describes the authorization rule.
  final String? keyName,

  /// Primary connection string of the created namespace authorization rule.
  final String? primaryConnectionString,

  /// A base64-encoded 256-bit primary key for signing and validating the SAS token.
  final String? primaryKey,

  /// Secondary connection string of the created namespace authorization rule.
  final String? secondaryConnectionString,

  /// A base64-encoded 256-bit secondary key for signing and validating the SAS token.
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
