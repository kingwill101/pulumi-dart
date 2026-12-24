// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_dhcp_options_filter.dart';

/// {@template pulumi_ec2_get_vpc_dhcp_options_get_vpc_dhcp_options_args_doc}
/// Arguments for getVpcDhcpOptions.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_dhcp_options_get_vpc_dhcp_options_args_doc}
class const GetVpcDhcpOptionsArgs({
  /// EC2 DHCP Options ID.
  final pulumi.Input<String?>? dhcpOptionsId,

  /// List of custom filters as described below.
  final pulumi.Input<List<GetVpcDhcpOptionsFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpOptionsId': ?dhcpOptionsId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcDhcpOptionsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetVpcDhcpOptionsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpOptionsId: pulumi.decodeOptionalInput(
        map['dhcpOptionsId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcDhcpOptionsFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
