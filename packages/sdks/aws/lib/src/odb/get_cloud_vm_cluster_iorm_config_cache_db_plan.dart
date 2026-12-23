// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetCloudVmClusterIormConfigCacheDbPlan {
  /// Database name to which the IORM plan applies.
  final pulumi.Input<String> dbName;
  /// Flash cache limit for the database plan.
  final pulumi.Input<String> flashCacheLimit;
  /// Relative priority of the database in the IORM plan.
  final pulumi.Input<int> share;

  /// Creates a new [GetCloudVmClusterIormConfigCacheDbPlan].
  /// [dbName] Database name to which the IORM plan applies.
  /// [flashCacheLimit] Flash cache limit for the database plan.
  /// [share] Relative priority of the database in the IORM plan.
  const GetCloudVmClusterIormConfigCacheDbPlan({
    required this.dbName,
    required this.flashCacheLimit,
    required this.share,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': dbName,
      'flashCacheLimit': flashCacheLimit,
      'share': share,
    };
  }

  factory GetCloudVmClusterIormConfigCacheDbPlan.fromMap(Map<String, dynamic> map) {
    return GetCloudVmClusterIormConfigCacheDbPlan(
      dbName: pulumi.Input.fromValue(map['dbName'] as String),
      flashCacheLimit: pulumi.Input.fromValue(map['flashCacheLimit'] as String),
      share: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['share'])),
    );
  }
}
