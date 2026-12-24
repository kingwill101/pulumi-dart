// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceClone({
  /// The name of the allocated ip range for the private ip CloudSQL instance. For example: "google-managed-services-default". If set, the cloned instance ip will be created in the allocated range. The range name must comply with [RFC 1035](https://tools.ietf.org/html/rfc1035). Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  final pulumi.Input<String?>? allocatedIpRange,

  /// (SQL Server only, use with `pointInTime`) Clone only the specified databases from the source instance. Clone all databases if empty.
  final pulumi.Input<List<String>?>? databaseNames,

  /// The timestamp of the point in time that should be restored.
  ///
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? pointInTime,

  /// (Point-in-time recovery for PostgreSQL only) Clone to an instance in the specified zone. If no zone is specified, clone to the same zone as the source instance. [clone-unavailable-instance](https://cloud.google.com/sql/docs/postgres/clone-instance#clone-unavailable-instance)
  final pulumi.Input<String?>? preferredZone,

  /// The timestamp of when the source instance was deleted for a clone from a deleted instance.
  ///
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? sourceInstanceDeletionTime,

  /// Name of the source instance which will be cloned.
  required final pulumi.Input<String> sourceInstanceName,

  /// Id of source project where source instances exits, required for cross project clone scenario.
  final pulumi.Input<String?>? sourceProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': ?allocatedIpRange,
      'databaseNames': ?databaseNames,
      'pointInTime': ?pointInTime,
      'preferredZone': ?preferredZone,
      'sourceInstanceDeletionTime': ?sourceInstanceDeletionTime,
      'sourceInstanceName': sourceInstanceName,
      'sourceProject': ?sourceProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeOptionalInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      databaseNames: pulumi.decodeOptionalInput(
        map['databaseNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pointInTime: pulumi.decodeOptionalInput(
        map['pointInTime'],
        pulumi.decodeString,
      ),
      preferredZone: pulumi.decodeOptionalInput(
        map['preferredZone'],
        pulumi.decodeString,
      ),
      sourceInstanceDeletionTime: pulumi.decodeOptionalInput(
        map['sourceInstanceDeletionTime'],
        pulumi.decodeString,
      ),
      sourceInstanceName: pulumi.decodeInput(
        map['sourceInstanceName'],
        pulumi.decodeString,
      ),
      sourceProject: pulumi.decodeOptionalInput(
        map['sourceProject'],
        pulumi.decodeString,
      ),
    );
  }
}
