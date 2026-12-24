// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_type_response_datamigration_v1beta1.dart';
import 'reverse_ssh_connectivity_response_datamigration_v1beta1.dart';
import 'status_response_datamigration_v1beta1.dart';
import 'vpc_peering_connectivity_response_datamigration_v1beta1.dart';

/// Result data returned by getMigrationJob.
class const GetMigrationJobDatamigrationV1beta1Result({
  /// The timestamp when the migration job resource was created. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? createTime,

  /// The resource name (URI) of the destination connection profile.
  final String? destination,

  /// The database engine type and provider of the destination.
  final DatabaseTypeResponseDatamigrationV1beta1? destinationDatabase,

  /// The migration job display name.
  final String? displayName,

  /// The path to the dump file in Google Cloud Storage, in the format: (gs://[BUCKET_NAME]/[OBJECT_NAME]).
  final String? dumpPath,

  /// The duration of the migration job (in seconds). A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final String? duration,

  /// If the migration job is completed, the time when it was completed.
  final String? endTime,

  /// The error details in case of state FAILED.
  final StatusResponseDatamigrationV1beta1? error,

  /// The resource labels for migration job to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "1.3kg", "count": "3" }`.
  final Map<String, String>? labels,

  /// The name (URI) of this migration job resource, in the form of: projects/{project}/locations/{location}/migrationJobs/{migrationJob}.
  final String? name,

  /// The current migration job phase.
  final String? phase,

  /// The details needed to communicate to the source over Reverse SSH tunnel connectivity.
  final ReverseSshConnectivityResponseDatamigrationV1beta1?
  reverseSshConnectivity,

  /// The resource name (URI) of the source connection profile.
  final String? source,

  /// The database engine type and provider of the source.
  final DatabaseTypeResponseDatamigrationV1beta1? sourceDatabase,

  /// The current migration job state.
  final String? state,

  /// static ip connectivity data (default, no additional details needed).
  final Map<String, dynamic>? staticIpConnectivity,

  /// The migration job type.
  final String? type,

  /// The timestamp when the migration job resource was last updated. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? updateTime,

  /// The details of the VPC network that the source database is located in.
  final VpcPeeringConnectivityResponseDatamigrationV1beta1?
  vpcPeeringConnectivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'destination': ?destination,
      'destinationDatabase': ?destinationDatabase?.toMap(),
      'displayName': ?displayName,
      'dumpPath': ?dumpPath,
      'duration': ?duration,
      'endTime': ?endTime,
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'phase': ?phase,
      'reverseSshConnectivity': ?reverseSshConnectivity?.toMap(),
      'source': ?source,
      'sourceDatabase': ?sourceDatabase?.toMap(),
      'state': ?state,
      'staticIpConnectivity': ?staticIpConnectivity,
      'type': ?type,
      'updateTime': ?updateTime,
      'vpcPeeringConnectivity': ?vpcPeeringConnectivity?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destination: pulumi.decodeOptional(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationDatabase: pulumi.decodeNullableObject(
        map['destinationDatabase'],
        DatabaseTypeResponseDatamigrationV1beta1.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dumpPath: pulumi.decodeOptional(map['dumpPath'], pulumi.decodeString),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseDatamigrationV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phase: pulumi.decodeOptional(map['phase'], pulumi.decodeString),
      reverseSshConnectivity: pulumi.decodeNullableObject(
        map['reverseSshConnectivity'],
        ReverseSshConnectivityResponseDatamigrationV1beta1.fromMap,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      sourceDatabase: pulumi.decodeNullableObject(
        map['sourceDatabase'],
        DatabaseTypeResponseDatamigrationV1beta1.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      staticIpConnectivity: pulumi.decodeOptional(
        map['staticIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vpcPeeringConnectivity: pulumi.decodeNullableObject(
        map['vpcPeeringConnectivity'],
        VpcPeeringConnectivityResponseDatamigrationV1beta1.fromMap,
      ),
    );
  }
}
