// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_pool_filter.dart';

/// {@template pulumi_ec2_get_vpc_ipam_pool_get_vpc_ipam_pool_args_doc}
/// Arguments for getVpcIpamPool.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_ipam_pool_get_vpc_ipam_pool_args_doc}
class const GetVpcIpamPoolArgs({
  /// Tags that are required to create resources in using this pool.
  final pulumi.Input<Map<String, String>?>? allocationResourceTags,

  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpcIpamPoolFilter>?>? filters,

  /// ID of the IPAM pool.
  final pulumi.Input<String?>? id,

  /// ID of the IPAM pool you would like information on.
  final pulumi.Input<String?>? ipamPoolId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationResourceTags': ?allocationResourceTags,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcIpamPoolFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcIpamPoolFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'ipamPoolId': ?ipamPoolId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationResourceTags: pulumi.decodeOptionalInput(
        map['allocationResourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcIpamPoolFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipamPoolId: pulumi.decodeOptionalInput(
        map['ipamPoolId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
