// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudVmClusterIormConfigCacheDbPlan({
  /// Database name to which the IORM plan applies.
  required final pulumi.Input<String> dbName,

  /// Flash cache limit for the database plan.
  required final pulumi.Input<String> flashCacheLimit,

  /// Relative priority of the database in the IORM plan.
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
