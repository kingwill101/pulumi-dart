// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClusterIormConfigCacheDbPlan({
  /// The database name. For the default `DbPlan`, the `dbName` is `default`.
  required final pulumi.Input<String> dbName,

  /// The flash cache limit for this database. This value is internally configured based on the share value assigned to the database.
  required final pulumi.Input<String> flashCacheLimit,

  /// The relative priority of this database.
  required final pulumi.Input<int> share,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': dbName,
      'flashCacheLimit': flashCacheLimit,
      'share': share,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbName: pulumi.decodeInput(map['dbName'], pulumi.decodeString),
      flashCacheLimit: pulumi.decodeInput(
        map['flashCacheLimit'],
        pulumi.decodeString,
      ),
      share: pulumi.decodeInput(map['share'], pulumi.decodeInt),
    );
  }
}
