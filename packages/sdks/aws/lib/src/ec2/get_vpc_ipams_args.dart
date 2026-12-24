// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipams_filter.dart';

/// {@template pulumi_ec2_get_vpc_ipams_get_vpc_ipams_args_doc}
/// Arguments for getVpcIpams.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_ipams_get_vpc_ipams_args_doc}
class const GetVpcIpamsArgs({
  /// Custom filter block as described below.
  final pulumi.Input<List<GetVpcIpamsFilter>?>? filters,

  /// IDs of the IPAM resources to query for.
  final pulumi.Input<List<String>?>? ipamIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcIpamsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcIpamsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipamIds': ?ipamIds,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcIpamsFilter.fromMap),
      ),
      ipamIds: pulumi.decodeOptionalInput(
        map['ipamIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
