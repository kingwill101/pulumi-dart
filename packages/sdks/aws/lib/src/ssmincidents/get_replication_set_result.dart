// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_replication_set_region.dart';

/// Result data returned by getReplicationSet.
class const GetReplicationSetResult({
  /// ARN of the replication set.
  final String? arn,

  /// The ARN of the user who created the replication set.
  final String? createdBy,

  /// If `true`, the last remaining Region in a replication set can’t be deleted.
  final bool? deletionProtected,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ARN of the user who last modified the replication set.
  final String? lastModifiedBy,

  /// (**Deprecated**) The replication set's Regions. Use `regions` instead.
  final List<GetReplicationSetRegion>? region,

  /// The replication set's Regions.
  final List<GetReplicationSetRegion>? regions,

  /// The current status of the Region.
  /// * Valid Values: `ACTIVE` | `CREATING` | `UPDATING` | `DELETING` | `FAILED`
  final String? status,

  /// All tags applied to the replication set.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdBy': ?createdBy,
      'deletionProtected': ?deletionProtected,
      'id': ?id,
      'lastModifiedBy': ?lastModifiedBy,
      'region': ?switch (region) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationSetRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'regions': ?switch (regions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetReplicationSetRegion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      deletionProtected: pulumi.decodeOptional(
        map['deletionProtected'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(
        map['region'],
        (value) =>
            pulumi.decodeObjectList(value, GetReplicationSetRegion.fromMap),
      ),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) =>
            pulumi.decodeObjectList(value, GetReplicationSetRegion.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
