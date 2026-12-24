// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstancePointInTimeRestoreContext({
  /// The name of the allocated ip range for the private ip CloudSQL instance. For example: "google-managed-services-default". If set, the cloned instance ip will be created in the allocated range. The range name must comply with [RFC 1035](https://tools.ietf.org/html/rfc1035). Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  final pulumi.Input<String?>? allocatedIpRange,

  /// The Google Cloud Backup and Disaster Recovery Datasource URI.
  required final pulumi.Input<String> datasource,

  /// The timestamp of the point in time that should be restored.
  ///
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? pointInTime,

  /// Point-in-time recovery of an instance to the specified zone. If no zone is specified, then clone to the same primary zone as the source instance.
  final pulumi.Input<String?>? preferredZone,

  /// The region of the target instance where the datasource will be restored. For example: "us-central1".
  final pulumi.Input<String?>? region,

  /// The name of the target instance.
  final pulumi.Input<String?>? targetInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': ?allocatedIpRange,
      'datasource': datasource,
      'pointInTime': ?pointInTime,
      'preferredZone': ?preferredZone,
      'region': ?region,
      'targetInstance': ?targetInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeOptionalInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      datasource: pulumi.decodeInput(map['datasource'], pulumi.decodeString),
      pointInTime: pulumi.decodeOptionalInput(
        map['pointInTime'],
        pulumi.decodeString,
      ),
      preferredZone: pulumi.decodeOptionalInput(
        map['preferredZone'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetInstance: pulumi.decodeOptionalInput(
        map['targetInstance'],
        pulumi.decodeString,
      ),
    );
  }
}
