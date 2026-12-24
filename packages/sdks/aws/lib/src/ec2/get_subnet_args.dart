// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subnet_filter.dart';

/// {@template pulumi_ec2_get_subnet_get_subnet_args_doc}
/// Arguments for getSubnet.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_subnet_get_subnet_args_doc}
class const GetSubnetArgs({
  /// Availability zone where the subnet must reside.
  final pulumi.Input<String?>? availabilityZone,

  /// ID of the Availability Zone for the subnet. This argument is not supported in all regions or partitions. If necessary, use `availabilityZone` instead.
  final pulumi.Input<String?>? availabilityZoneId,

  /// CIDR block of the desired subnet.
  final pulumi.Input<String?>? cidrBlock,

  /// Whether the desired subnet must be the default subnet for its associated availability zone.
  final pulumi.Input<bool?>? defaultForAz,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<GetSubnetFilter>?>? filters,

  /// ID of the specific subnet to retrieve.
  final pulumi.Input<String?>? id,

  /// IPv6 CIDR block of the desired subnet.
  final pulumi.Input<String?>? ipv6CidrBlock,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State that the desired subnet must have.
  final pulumi.Input<String?>? state,

  /// Map of tags, each pair of which must exactly match a pair on the desired subnet.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the VPC that the desired subnet belongs to.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'cidrBlock': ?cidrBlock,
      'defaultForAz': ?defaultForAz,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSubnetFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetSubnetFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'ipv6CidrBlock': ?ipv6CidrBlock,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      defaultForAz: pulumi.decodeOptionalInput(
        map['defaultForAz'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSubnetFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipv6CidrBlock: pulumi.decodeOptionalInput(
        map['ipv6CidrBlock'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
