// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcIpamPoolCidrAllocation resources.
class const VpcIpamPoolCidrAllocationState({
  /// CIDR you want to assign to the pool.
  final pulumi.Input<String?>? cidr,

  /// Description for the allocation.
  final pulumi.Input<String?>? description,

  /// Exclude a particular CIDR range from being returned by the pool.
  final pulumi.Input<List<String>?>? disallowedCidrs,

  /// ID of the allocation.
  final pulumi.Input<String?>? ipamPoolAllocationId,

  /// ID of the pool to which you want to assign a CIDR.
  final pulumi.Input<String?>? ipamPoolId,

  /// Netmask length of the CIDR you would like to allocate to the IPAM pool. Valid Values: `0-128`.
  final pulumi.Input<int?>? netmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the resource.
  final pulumi.Input<String?>? resourceId,

  /// Owner of the resource.
  final pulumi.Input<String?>? resourceOwner,

  /// Type of the resource.
  final pulumi.Input<String?>? resourceType,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'description': ?description,
      'disallowedCidrs': ?disallowedCidrs,
      'ipamPoolAllocationId': ?ipamPoolAllocationId,
      'ipamPoolId': ?ipamPoolId,
      'netmaskLength': ?netmaskLength,
      'region': ?region,
      'resourceId': ?resourceId,
      'resourceOwner': ?resourceOwner,
      'resourceType': ?resourceType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disallowedCidrs: pulumi.decodeOptionalInput(
        map['disallowedCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipamPoolAllocationId: pulumi.decodeOptionalInput(
        map['ipamPoolAllocationId'],
        pulumi.decodeString,
      ),
      ipamPoolId: pulumi.decodeOptionalInput(
        map['ipamPoolId'],
        pulumi.decodeString,
      ),
      netmaskLength: pulumi.decodeOptionalInput(
        map['netmaskLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceOwner: pulumi.decodeOptionalInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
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
