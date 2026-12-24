// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_job_dump_flags.dart';
import 'migration_job_objects_config.dart';
import 'migration_job_performance_config.dart';
import 'migration_job_postgres_homogeneous_config.dart';
import 'migration_job_reverse_ssh_connectivity.dart';
import 'migration_job_vpc_peering_connectivity.dart';

/// {@template pulumi_databasemigrationservice_migration_job_migration_job_args_doc}
/// The set of arguments for MigrationJob.
/// {@endtemplate}
/// {@macro pulumi_databasemigrationservice_migration_job_migration_job_args_doc}
class const MigrationJobArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The desired state of the migration job. If set to `RUNNING`, the migration job will be started.
  /// Possible values are: `NOT_STARTED`, `RUNNING`.
  final pulumi.Input<String?>? desiredState,

  /// The name of the destination connection profile resource in the form of projects/{project}/locations/{location}/connectionProfiles/{destinationConnectionProfile}.
  required final pulumi.Input<String> destination,

  /// The migration job display name.
  final pulumi.Input<String?>? displayName,

  /// The initial dump flags.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobDumpFlags?>? dumpFlags,

  /// The path to the dump file in Google Cloud Storage,
  /// in the format: (gs://[BUCKET_NAME]/[OBJECT_NAME]).
  /// This field and the "dumpFlags" field are mutually exclusive.
  final pulumi.Input<String?>? dumpPath,

  /// The type of the data dump. Supported for MySQL to CloudSQL for MySQL
  /// migrations only.
  /// Possible values are: `LOGICAL`, `PHYSICAL`.
  final pulumi.Input<String?>? dumpType,

  /// The resource labels for migration job to use to annotate any related underlying resources such as Compute Engine VMs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the migration job should reside.
  final pulumi.Input<String?>? location,

  /// The ID of the migration job.
  required final pulumi.Input<String> migrationJobId,

  /// The objects that need to be migrated. If unset, the default is to migrate
  /// all objects available on the source.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobObjectsConfig?>? objectsConfig,

  /// Data dump parallelism settings used by the migration.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobPerformanceConfig?>? performanceConfig,

  /// PostgreSQL to PostgreSQL configuration.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobPostgresHomogeneousConfig?>?
  postgresHomogeneousConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The details of the VPC network that the source database is located in.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobReverseSshConnectivity?>?
  reverseSshConnectivity,

  /// The name of the source connection profile resource in the form of projects/{project}/locations/{location}/connectionProfiles/{sourceConnectionProfile}.
  required final pulumi.Input<String> source,

  /// If set to an empty object (`{}`), the source database will allow incoming
  /// connections from the public IP of the destination database.
  /// You can retrieve the public IP of the Cloud SQL instance from the
  /// Cloud SQL console or using Cloud SQL APIs.
  final pulumi.Input<Map<String, dynamic>?>? staticIpConnectivity,

  /// If set to true, will stop the pulumi up if there are validation warnings.
  final pulumi.Input<bool?>? stopOnWarnings,

  /// The type of the migration job.
  /// Possible values are: `ONE_TIME`, `CONTINUOUS`.
  required final pulumi.Input<String> type,

  /// The details of the VPC network that the source database is located in.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobVpcPeeringConnectivity?>?
  vpcPeeringConnectivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'desiredState': ?desiredState,
      'destination': destination,
      'displayName': ?displayName,
      'dumpFlags':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobDumpFlags,
            Map<String, dynamic>
          >(dumpFlags, (value) => value.toMap()),
      'dumpPath': ?dumpPath,
      'dumpType': ?dumpType,
      'labels': ?labels,
      'location': ?location,
      'migrationJobId': migrationJobId,
      'objectsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobObjectsConfig,
            Map<String, dynamic>
          >(objectsConfig, (value) => value.toMap()),
      'performanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobPerformanceConfig,
            Map<String, dynamic>
          >(performanceConfig, (value) => value.toMap()),
      'postgresHomogeneousConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobPostgresHomogeneousConfig,
            Map<String, dynamic>
          >(postgresHomogeneousConfig, (value) => value.toMap()),
      'project': ?project,
      'reverseSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobReverseSshConnectivity,
            Map<String, dynamic>
          >(reverseSshConnectivity, (value) => value.toMap()),
      'source': source,
      'staticIpConnectivity': ?staticIpConnectivity,
      'stopOnWarnings': ?stopOnWarnings,
      'type': type,
      'vpcPeeringConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobVpcPeeringConnectivity,
            Map<String, dynamic>
          >(vpcPeeringConnectivity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dumpFlags: pulumi.decodeOptionalObjectInput(
        map['dumpFlags'],
        MigrationJobDumpFlags.fromMap,
      ),
      dumpPath: pulumi.decodeOptionalInput(
        map['dumpPath'],
        pulumi.decodeString,
      ),
      dumpType: pulumi.decodeOptionalInput(
        map['dumpType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrationJobId: pulumi.decodeInput(
        map['migrationJobId'],
        pulumi.decodeString,
      ),
      objectsConfig: pulumi.decodeOptionalObjectInput(
        map['objectsConfig'],
        MigrationJobObjectsConfig.fromMap,
      ),
      performanceConfig: pulumi.decodeOptionalObjectInput(
        map['performanceConfig'],
        MigrationJobPerformanceConfig.fromMap,
      ),
      postgresHomogeneousConfig: pulumi.decodeOptionalObjectInput(
        map['postgresHomogeneousConfig'],
        MigrationJobPostgresHomogeneousConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reverseSshConnectivity: pulumi.decodeOptionalObjectInput(
        map['reverseSshConnectivity'],
        MigrationJobReverseSshConnectivity.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      staticIpConnectivity: pulumi.decodeOptionalInput(
        map['staticIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      stopOnWarnings: pulumi.decodeOptionalInput(
        map['stopOnWarnings'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vpcPeeringConnectivity: pulumi.decodeOptionalObjectInput(
        map['vpcPeeringConnectivity'],
        MigrationJobVpcPeeringConnectivity.fromMap,
      ),
    );
  }
}
