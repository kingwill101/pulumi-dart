// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceClone({
  /// The name of the allocated ip range for the private ip CloudSQL instance. For example: "google-managed-services-default". If set, the cloned instance ip will be created in the allocated range. The range name must comply with [RFC 1035](https://tools.ietf.org/html/rfc1035). Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  required final pulumi.Input<String> allocatedIpRange,

  /// (SQL Server only, use with point_in_time) clone only the specified databases from the source instance. Clone all databases if empty.
  required final pulumi.Input<List<String>> databaseNames,

  /// The timestamp of the point in time that should be restored.
  required final pulumi.Input<String> pointInTime,

  /// (Point-in-time recovery for PostgreSQL only) Clone to an instance in the specified zone. If no zone is specified, clone to the same zone as the source instance.
  required final pulumi.Input<String> preferredZone,

  /// The timestamp of when the source instance was deleted for a clone from a deleted instance.
  required final pulumi.Input<String> sourceInstanceDeletionTime,

  /// The name of the instance from which the point in time should be restored.
  required final pulumi.Input<String> sourceInstanceName,

  /// The project ID of the source project
  required final pulumi.Input<String> sourceProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': allocatedIpRange,
      'databaseNames': databaseNames,
      'pointInTime': pointInTime,
      'preferredZone': preferredZone,
      'sourceInstanceDeletionTime': sourceInstanceDeletionTime,
      'sourceInstanceName': sourceInstanceName,
      'sourceProject': sourceProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      databaseNames: pulumi.decodeInput(
        map['databaseNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pointInTime: pulumi.decodeInput(map['pointInTime'], pulumi.decodeString),
      preferredZone: pulumi.decodeInput(
        map['preferredZone'],
        pulumi.decodeString,
      ),
      sourceInstanceDeletionTime: pulumi.decodeInput(
        map['sourceInstanceDeletionTime'],
        pulumi.decodeString,
      ),
      sourceInstanceName: pulumi.decodeInput(
        map['sourceInstanceName'],
        pulumi.decodeString,
      ),
      sourceProject: pulumi.decodeInput(
        map['sourceProject'],
        pulumi.decodeString,
      ),
    );
  }
}
