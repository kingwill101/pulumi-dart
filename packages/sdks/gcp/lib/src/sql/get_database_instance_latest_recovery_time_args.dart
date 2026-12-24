// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_database_instance_latest_recovery_time_get_database_instance_latest_recovery_time_args_doc}
/// Arguments for getDatabaseInstanceLatestRecoveryTime.
/// {@endtemplate}
/// {@macro pulumi_sql_get_database_instance_latest_recovery_time_get_database_instance_latest_recovery_time_args_doc}
class const GetDatabaseInstanceLatestRecoveryTimeArgs({
  /// The name of the instance.
  required final pulumi.Input<String> instance,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? sourceInstanceDeletionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instance': instance,
      'project': ?project,
      'sourceInstanceDeletionTime': ?sourceInstanceDeletionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceInstanceDeletionTime: pulumi.decodeOptionalInput(
        map['sourceInstanceDeletionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
