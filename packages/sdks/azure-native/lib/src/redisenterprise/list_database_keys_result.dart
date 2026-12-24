// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listDatabaseKeys.
class const ListDatabaseKeysResult({
  /// The current primary key that clients can use to authenticate
  final String? primaryKey,

  /// The current secondary key that clients can use to authenticate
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
