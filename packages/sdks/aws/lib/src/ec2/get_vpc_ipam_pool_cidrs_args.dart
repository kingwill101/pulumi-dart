// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_pool_cidrs_filter.dart';

/// {@template pulumi_ec2_get_vpc_ipam_pool_cidrs_get_vpc_ipam_pool_cidrs_args_doc}
/// Arguments for getVpcIpamPoolCidrs.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_ipam_pool_cidrs_get_vpc_ipam_pool_cidrs_args_doc}
class const GetVpcIpamPoolCidrsArgs({
  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpcIpamPoolCidrsFilter>?>? filters,

  /// ID of the IPAM pool you would like the list of provisioned CIDRs.
  required final pulumi.Input<String> ipamPoolId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcIpamPoolCidrsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcIpamPoolCidrsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipamPoolId': ipamPoolId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcIpamPoolCidrsFilter.fromMap),
      ),
      ipamPoolId: pulumi.decodeInput(map['ipamPoolId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
