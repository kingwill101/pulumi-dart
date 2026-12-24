// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listIotDpsResourceKeysForKeyName.
class const ListIotDpsResourceKeysForKeyNameResult({
  /// Name of the key.
  final String? keyName,

  /// Primary SAS key value.
  final String? primaryKey,

  /// Rights that this key has.
  final String? rights,

  /// Secondary SAS key value.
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
