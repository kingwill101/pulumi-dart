// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dms_replication_subnet_group_replication_subnet_group_args_doc}
/// The set of arguments for ReplicationSubnetGroup.
/// {@endtemplate}
/// {@macro pulumi_dms_replication_subnet_group_replication_subnet_group_args_doc}
class const ReplicationSubnetGroupArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Description for the subnet group.
  required final pulumi.Input<String> replicationSubnetGroupDescription,

  /// Name for the replication subnet group. This value is stored as a lowercase string. It must contain no more than 255 alphanumeric characters, periods, spaces, underscores, or hyphens and cannot be `default`.
  required final pulumi.Input<String> replicationSubnetGroupId,

  /// List of at least 2 EC2 subnet IDs for the subnet group. The subnets must cover at least 2 availability zones.
  required final pulumi.Input<List<String>> subnetIds,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'replicationSubnetGroupDescription': replicationSubnetGroupDescription,
      'replicationSubnetGroupId': replicationSubnetGroupId,
      'subnetIds': subnetIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationSubnetGroupDescription: pulumi.decodeInput(
        map['replicationSubnetGroupDescription'],
        pulumi.decodeString,
      ),
      replicationSubnetGroupId: pulumi.decodeInput(
        map['replicationSubnetGroupId'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
