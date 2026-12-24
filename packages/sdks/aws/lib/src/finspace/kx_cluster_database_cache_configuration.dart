// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterDatabaseCacheConfiguration({
  /// Type of disk cache.
  required final pulumi.Input<String> cacheType,

  /// Paths within the database to cache.
  final pulumi.Input<List<String>?>? dbPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cacheType': cacheType, 'dbPaths': ?dbPaths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheType: pulumi.decodeInput(map['cacheType'], pulumi.decodeString),
      dbPaths: pulumi.decodeOptionalInput(
        map['dbPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
