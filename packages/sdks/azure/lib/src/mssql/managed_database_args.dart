// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_database_long_term_retention_policy.dart';
import 'managed_database_point_in_time_restore.dart';

/// {@template pulumi_mssql_managed_database_managed_database_args_doc}
/// The set of arguments for ManagedDatabase.
/// {@endtemplate}
/// {@macro pulumi_mssql_managed_database_managed_database_args_doc}
class const ManagedDatabaseArgs({
  /// A `longTermRetentionPolicy` block as defined below.
  final pulumi.Input<ManagedDatabaseLongTermRetentionPolicy?>?
  longTermRetentionPolicy,

  /// The ID of the Azure SQL Managed Instance on which to create this Managed Database. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managedInstanceId,

  /// The name of the Managed Database to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `pointInTimeRestore` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ManagedDatabasePointInTimeRestore?>? pointInTimeRestore,

  /// The backup retention period in days. This is how many days Point-in-Time Restore will be supported.
  final pulumi.Input<int?>? shortTermRetentionDays,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'longTermRetentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDatabaseLongTermRetentionPolicy,
            Map<String, dynamic>
          >(longTermRetentionPolicy, (value) => value.toMap()),
      'managedInstanceId': managedInstanceId,
      'name': ?name,
      'pointInTimeRestore':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDatabasePointInTimeRestore,
            Map<String, dynamic>
          >(pointInTimeRestore, (value) => value.toMap()),
      'shortTermRetentionDays': ?shortTermRetentionDays,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      longTermRetentionPolicy: pulumi.decodeOptionalObjectInput(
        map['longTermRetentionPolicy'],
        ManagedDatabaseLongTermRetentionPolicy.fromMap,
      ),
      managedInstanceId: pulumi.decodeInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pointInTimeRestore: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRestore'],
        ManagedDatabasePointInTimeRestore.fromMap,
      ),
      shortTermRetentionDays: pulumi.decodeOptionalInput(
        map['shortTermRetentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
