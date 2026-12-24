// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secondary_subnet_timeouts.dart';

/// {@template pulumi_ec2_secondary_subnet_secondary_subnet_args_doc}
/// The set of arguments for SecondarySubnet.
/// {@endtemplate}
/// {@macro pulumi_ec2_secondary_subnet_secondary_subnet_args_doc}
class const SecondarySubnetArgs({
  /// Availability Zone for the secondary subnet. Cannot be specified with `availabilityZoneId`.
  final pulumi.Input<String?>? availabilityZone,

  /// ID of the Availability Zone for the secondary subnet. This option is preferred over `availabilityZone` as it provides a consistent identifier across AWS accounts. Cannot be specified with `availabilityZone`.
  final pulumi.Input<String?>? availabilityZoneId,

  /// IPv4 CIDR block for the secondary subnet. The CIDR block size must be between `/12` and `/28`.
  required final pulumi.Input<String> ipv4CidrBlock,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the secondary network in which to create the secondary subnet.
  required final pulumi.Input<String> secondaryNetworkId,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<SecondarySubnetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'ipv4CidrBlock': ipv4CidrBlock,
      'region': ?region,
      'secondaryNetworkId': secondaryNetworkId,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SecondarySubnetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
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
      ipv4CidrBlock: pulumi.decodeInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryNetworkId: pulumi.decodeInput(
        map['secondaryNetworkId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SecondarySubnetTimeouts.fromMap,
      ),
    );
  }
}
