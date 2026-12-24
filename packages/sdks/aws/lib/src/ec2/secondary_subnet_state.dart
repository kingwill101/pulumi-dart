// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secondary_subnet_ipv4_cidr_block_association.dart';
import 'secondary_subnet_timeouts.dart';

/// Input properties used for looking up and filtering SecondarySubnet resources.
class const SecondarySubnetState({
  /// ARN of the secondary subnet.
  final pulumi.Input<String?>? arn,

  /// Availability Zone for the secondary subnet. Cannot be specified with `availabilityZoneId`.
  final pulumi.Input<String?>? availabilityZone,

  /// ID of the Availability Zone for the secondary subnet. This option is preferred over `availabilityZone` as it provides a consistent identifier across AWS accounts. Cannot be specified with `availabilityZone`.
  final pulumi.Input<String?>? availabilityZoneId,

  /// IPv4 CIDR block for the secondary subnet. The CIDR block size must be between `/12` and `/28`.
  final pulumi.Input<String?>? ipv4CidrBlock,

  /// A list of IPv4 CIDR block associations for the secondary network.
  final pulumi.Input<List<SecondarySubnetIpv4CidrBlockAssociation>?>?
  ipv4CidrBlockAssociations,

  /// ID of the AWS account that owns the secondary subnet.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the secondary network in which to create the secondary subnet.
  final pulumi.Input<String?>? secondaryNetworkId,

  /// Type of the secondary network (e.g., `rdma`).
  final pulumi.Input<String?>? secondaryNetworkType,

  /// ID of the secondary subnet.
  final pulumi.Input<String?>? secondarySubnetId,

  /// State of the IPv4 CIDR block association.
  final pulumi.Input<String?>? state,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<SecondarySubnetTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'ipv4CidrBlock': ?ipv4CidrBlock,
      'ipv4CidrBlockAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecondarySubnetIpv4CidrBlockAssociation>,
            List<Map<String, dynamic>>
          >(
            ipv4CidrBlockAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  SecondarySubnetIpv4CidrBlockAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ?ownerId,
      'region': ?region,
      'secondaryNetworkId': ?secondaryNetworkId,
      'secondaryNetworkType': ?secondaryNetworkType,
      'secondarySubnetId': ?secondarySubnetId,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SecondarySubnetTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      ipv4CidrBlock: pulumi.decodeOptionalInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      ipv4CidrBlockAssociations: pulumi.decodeOptionalInput(
        map['ipv4CidrBlockAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          SecondarySubnetIpv4CidrBlockAssociation.fromMap,
        ),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryNetworkId: pulumi.decodeOptionalInput(
        map['secondaryNetworkId'],
        pulumi.decodeString,
      ),
      secondaryNetworkType: pulumi.decodeOptionalInput(
        map['secondaryNetworkType'],
        pulumi.decodeString,
      ),
      secondarySubnetId: pulumi.decodeOptionalInput(
        map['secondarySubnetId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SecondarySubnetTimeouts.fromMap,
      ),
    );
  }
}
