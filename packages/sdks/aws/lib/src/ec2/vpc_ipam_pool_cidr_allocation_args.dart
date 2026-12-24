// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_ipam_pool_cidr_allocation_vpc_ipam_pool_cidr_allocation_args_doc}
/// The set of arguments for VpcIpamPoolCidrAllocation.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_ipam_pool_cidr_allocation_vpc_ipam_pool_cidr_allocation_args_doc}
class const VpcIpamPoolCidrAllocationArgs({
  /// CIDR you want to assign to the pool.
  final pulumi.Input<String?>? cidr,

  /// Description for the allocation.
  final pulumi.Input<String?>? description,

  /// Exclude a particular CIDR range from being returned by the pool.
  final pulumi.Input<List<String>?>? disallowedCidrs,

  /// ID of the pool to which you want to assign a CIDR.
  required final pulumi.Input<String> ipamPoolId,

  /// Netmask length of the CIDR you would like to allocate to the IPAM pool. Valid Values: `0-128`.
  final pulumi.Input<int?>? netmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'description': ?description,
      'disallowedCidrs': ?disallowedCidrs,
      'ipamPoolId': ipamPoolId,
      'netmaskLength': ?netmaskLength,
      'region': ?region,
      'tags': ?tags,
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
      ipamPoolId: pulumi.decodeInput(map['ipamPoolId'], pulumi.decodeString),
      netmaskLength: pulumi.decodeOptionalInput(
        map['netmaskLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
