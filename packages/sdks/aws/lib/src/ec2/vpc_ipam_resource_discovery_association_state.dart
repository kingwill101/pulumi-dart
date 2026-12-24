// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcIpamResourceDiscoveryAssociation resources.
class const VpcIpamResourceDiscoveryAssociationState({
  /// ARN of IPAM Resource Discovery Association.
  final pulumi.Input<String?>? arn,

  /// ARN of the IPAM.
  final pulumi.Input<String?>? ipamArn,

  /// ID of the IPAM to associate.
  final pulumi.Input<String?>? ipamId,

  /// Home region of the IPAM.
  final pulumi.Input<String?>? ipamRegion,

  /// ID of the Resource Discovery to associate.
  final pulumi.Input<String?>? ipamResourceDiscoveryId,

  /// Boolean to identify if the Resource Discovery is the accounts default resource discovery.
  final pulumi.Input<bool?>? isDefault,

  /// Account ID for the account that manages the Resource Discovery
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Lifecycle state of the association when you associate or disassociate a resource discovery.
  final pulumi.Input<String?>? state,

  /// Map of tags to add to the IPAM resource discovery association resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'ipamArn': ?ipamArn,
      'ipamId': ?ipamId,
      'ipamRegion': ?ipamRegion,
      'ipamResourceDiscoveryId': ?ipamResourceDiscoveryId,
      'isDefault': ?isDefault,
      'ownerId': ?ownerId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ipamArn: pulumi.decodeOptionalInput(map['ipamArn'], pulumi.decodeString),
      ipamId: pulumi.decodeOptionalInput(map['ipamId'], pulumi.decodeString),
      ipamRegion: pulumi.decodeOptionalInput(
        map['ipamRegion'],
        pulumi.decodeString,
      ),
      ipamResourceDiscoveryId: pulumi.decodeOptionalInput(
        map['ipamResourceDiscoveryId'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
