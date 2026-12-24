// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listIotHubResourceKeysForKeyName.
class const ListIotHubResourceKeysForKeyNameResult({
  /// The name of the shared access policy.
  final String? keyName,

  /// The primary key.
  final String? primaryKey,

  /// The permissions assigned to the shared access policy.
  final String? rights,

  /// The secondary key.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'primaryKey': ?primaryKey,
      'rights': ?rights,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      rights: pulumi.decodeOptional(map['rights'], pulumi.decodeString),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
