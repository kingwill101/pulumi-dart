// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_ipam_pool_cidr_cidr_authorization_context.dart';

/// {@template pulumi_ec2_vpc_ipam_pool_cidr_vpc_ipam_pool_cidr_args_doc}
/// The set of arguments for VpcIpamPoolCidr.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_ipam_pool_cidr_vpc_ipam_pool_cidr_args_doc}
class const VpcIpamPoolCidrArgs({
  /// CIDR you want to assign to the pool. Conflicts with `netmaskLength`.
  final pulumi.Input<String?>? cidr,

  /// Signed document that proves that you are authorized to bring the specified IP address range to Amazon using BYOIP. This is not stored in the state file. See cidrAuthorizationContext for more information.
  final pulumi.Input<VpcIpamPoolCidrCidrAuthorizationContext?>?
  cidrAuthorizationContext,

  /// ID of the pool to which you want to assign a CIDR.
  required final pulumi.Input<String> ipamPoolId,

  /// If provided, the CIDR provisioned into the specified pool will be the next available CIDR given this declared netmask length. Conflicts with `cidr`.
  final pulumi.Input<int?>? netmaskLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'cidrAuthorizationContext':
          ?pulumi.Input.mapOptionalInputValue<
            VpcIpamPoolCidrCidrAuthorizationContext,
            Map<String, dynamic>
          >(cidrAuthorizationContext, (value) => value.toMap()),
      'ipamPoolId': ipamPoolId,
      'netmaskLength': ?netmaskLength,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      cidrAuthorizationContext: pulumi.decodeOptionalObjectInput(
        map['cidrAuthorizationContext'],
        VpcIpamPoolCidrCidrAuthorizationContext.fromMap,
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
