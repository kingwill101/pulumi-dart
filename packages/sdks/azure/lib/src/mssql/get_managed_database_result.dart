// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_database_long_term_retention_policy.dart';
import 'get_managed_database_point_in_time_restore.dart';

/// Result data returned by getManagedDatabase.
class const GetManagedDatabaseResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `longTermRetentionPolicy` block as defined below.
  final List<GetManagedDatabaseLongTermRetentionPolicy>?
  longTermRetentionPolicies,
  final String? managedInstanceId,

  /// The name of the Managed Instance.
  final String? managedInstanceName,
  final String? name,

  /// A `pointInTimeRestore` block as defined below.
  final List<GetManagedDatabasePointInTimeRestore>? pointInTimeRestores,

  /// The name of the Resource Group where the Azure SQL Azure Managed Instance exists.
  final String? resourceGroupName,

  /// The backup retention period in days. This is how many days Point-in-Time Restore will be supported.
  final int? shortTermRetentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'longTermRetentionPolicies': ?switch (longTermRetentionPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDatabaseLongTermRetentionPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedInstanceId': ?managedInstanceId,
      'managedInstanceName': ?managedInstanceName,
      'name': ?name,
      'pointInTimeRestores': ?switch (pointInTimeRestores) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDatabasePointInTimeRestore,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'shortTermRetentionDays': ?shortTermRetentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      longTermRetentionPolicies: pulumi.decodeOptional(
        map['longTermRetentionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDatabaseLongTermRetentionPolicy.fromMap,
        ),
      ),
      managedInstanceId: pulumi.decodeOptional(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeOptional(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pointInTimeRestores: pulumi.decodeOptional(
        map['pointInTimeRestores'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDatabasePointInTimeRestore.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shortTermRetentionDays: pulumi.decodeOptional(
        map['shortTermRetentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
