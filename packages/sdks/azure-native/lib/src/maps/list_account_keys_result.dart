// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAccountKeys.
class const ListAccountKeysResult({
  /// The primary key for accessing the Maps REST APIs.
  final String? primaryKey,

  /// The last updated date and time of the primary key.
  final String? primaryKeyLastUpdated,

  /// The secondary key for accessing the Maps REST APIs.
  final String? secondaryKey,

  /// The last updated date and time of the secondary key.
  final String? secondaryKeyLastUpdated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryKey': ?primaryKey,
      'primaryKeyLastUpdated': ?primaryKeyLastUpdated,
      'secondaryKey': ?secondaryKey,
      'secondaryKeyLastUpdated': ?secondaryKeyLastUpdated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      primaryKeyLastUpdated: pulumi.decodeOptional(
        map['primaryKeyLastUpdated'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      secondaryKeyLastUpdated: pulumi.decodeOptional(
        map['secondaryKeyLastUpdated'],
        pulumi.decodeString,
      ),
    );
  }
}
