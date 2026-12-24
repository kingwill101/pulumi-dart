// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listDatabaseAccountKeys.
class const ListDatabaseAccountKeysResult({
  /// Base 64 encoded value of the primary read-write key.
  final String? primaryMasterKey,

  /// Base 64 encoded value of the primary read-only key.
  final String? primaryReadonlyMasterKey,

  /// Base 64 encoded value of the secondary read-write key.
  final String? secondaryMasterKey,

  /// Base 64 encoded value of the secondary read-only key.
  final String? secondaryReadonlyMasterKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryMasterKey': ?primaryMasterKey,
      'primaryReadonlyMasterKey': ?primaryReadonlyMasterKey,
      'secondaryMasterKey': ?secondaryMasterKey,
      'secondaryReadonlyMasterKey': ?secondaryReadonlyMasterKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryMasterKey: pulumi.decodeOptional(
        map['primaryMasterKey'],
        pulumi.decodeString,
      ),
      primaryReadonlyMasterKey: pulumi.decodeOptional(
        map['primaryReadonlyMasterKey'],
        pulumi.decodeString,
      ),
      secondaryMasterKey: pulumi.decodeOptional(
        map['secondaryMasterKey'],
        pulumi.decodeString,
      ),
      secondaryReadonlyMasterKey: pulumi.decodeOptional(
        map['secondaryReadonlyMasterKey'],
        pulumi.decodeString,
      ),
    );
  }
}
