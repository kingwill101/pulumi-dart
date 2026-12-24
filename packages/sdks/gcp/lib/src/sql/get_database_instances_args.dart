// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_database_instances_get_database_instances_args_doc}
/// Arguments for getDatabaseInstances.
/// {@endtemplate}
/// {@macro pulumi_sql_get_database_instances_get_database_instances_args_doc}
class const GetDatabaseInstancesArgs({
  /// To filter out the Cloud SQL instances which are of the specified database version.
  final pulumi.Input<String?>? databaseVersion,

  /// The ID of the project in which the resources belong. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// To filter out the Cloud SQL instances which are located in the specified region.
  final pulumi.Input<String?>? region,

  /// To filter out the Cloud SQL instances based on the current serving state of the database instance. Supported values include `SQL_INSTANCE_STATE_UNSPECIFIED`, `RUNNABLE`, `SUSPENDED`, `PENDING_DELETE`, `PENDING_CREATE`, `MAINTENANCE`, `FAILED`.
  final pulumi.Input<String?>? state,

  /// To filter out the Cloud SQL instances based on the tier(or machine type) of the database instances.
  final pulumi.Input<String?>? tier,

  /// To filter out the Cloud SQL instances which are located in the specified zone. This zone refers to the Compute Engine zone that the instance is currently serving from.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseVersion': ?databaseVersion,
      'project': ?project,
      'region': ?region,
      'state': ?state,
      'tier': ?tier,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseVersion: pulumi.decodeOptionalInput(
        map['databaseVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
