// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_filter.dart';

/// {@template pulumi_ec2_get_vpc_get_vpc_args_doc}
/// Arguments for getVpc.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_vpc_get_vpc_args_doc}
class const GetVpcArgs({
  /// CIDR block of the desired VPC.
  final pulumi.Input<String?>? cidrBlock,

  /// Boolean constraint on whether the desired VPC is the default VPC for the region.
  final pulumi.Input<bool?>? default_,

  /// DHCP options ID of the desired VPC.
  final pulumi.Input<String?>? dhcpOptionsId,

  /// Custom filter block as described below. See `filter` Block below.
  final pulumi.Input<List<GetVpcFilter>?>? filters,

  /// ID of the specific VPC to retrieve.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current state of the desired VPC. Can be either `"pending"` or `"available"`.
  final pulumi.Input<String?>? state,

  /// Map of tags, each pair of which must exactly match a pair on the desired VPC.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'default': ?default_,
      'dhcpOptionsId': ?dhcpOptionsId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetVpcFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetVpcFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      dhcpOptionsId: pulumi.decodeOptionalInput(
        map['dhcpOptionsId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetVpcFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
