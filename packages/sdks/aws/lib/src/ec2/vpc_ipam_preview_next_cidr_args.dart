// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_ipam_preview_next_cidr_vpc_ipam_preview_next_cidr_args_doc}
/// The set of arguments for VpcIpamPreviewNextCidr.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_ipam_preview_next_cidr_vpc_ipam_preview_next_cidr_args_doc}
class const VpcIpamPreviewNextCidrArgs({
  /// Exclude a particular CIDR range from being returned by the pool.
  final pulumi.Input<List<String>?>? disallowedCidrs,

  /// ID of the pool to which you want to assign a CIDR.
  required final pulumi.Input<String> ipamPoolId,

  /// Netmask length of the CIDR you would like to preview from the IPAM pool.
  final pulumi.Input<int?>? netmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disallowedCidrs': ?disallowedCidrs,
      'ipamPoolId': ipamPoolId,
      'netmaskLength': ?netmaskLength,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
