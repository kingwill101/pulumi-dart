// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secondary_network_ipv4_cidr_block_association.dart';
import 'secondary_network_timeouts.dart';

/// Input properties used for looking up and filtering SecondaryNetwork resources.
class const SecondaryNetworkState({
  /// ARN of the secondary network.
  final pulumi.Input<String?>? arn,

  /// IPv4 CIDR block for the secondary network. The CIDR block size must be between `/12` and `/28`.
  final pulumi.Input<String?>? ipv4CidrBlock,

  /// A list of IPv4 CIDR block associations for the secondary network.
  final pulumi.Input<List<SecondaryNetworkIpv4CidrBlockAssociation>?>?
  ipv4CidrBlockAssociations,

  /// Type of secondary network. Currently only `rdma` is supported.
  final pulumi.Input<String?>? networkType,
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the secondary network.
  final pulumi.Input<String?>? secondaryNetworkId,

  /// State of the IPv4 CIDR block association.
  final pulumi.Input<String?>? state,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<SecondaryNetworkTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'ipv4CidrBlock': ?ipv4CidrBlock,
      'ipv4CidrBlockAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecondaryNetworkIpv4CidrBlockAssociation>,
            List<Map<String, dynamic>>
          >(
            ipv4CidrBlockAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  SecondaryNetworkIpv4CidrBlockAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkType': ?networkType,
      'ownerId': ?ownerId,
      'region': ?region,
      'secondaryNetworkId': ?secondaryNetworkId,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SecondaryNetworkTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ipv4CidrBlock: pulumi.decodeOptionalInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      ipv4CidrBlockAssociations: pulumi.decodeOptionalInput(
        map['ipv4CidrBlockAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          SecondaryNetworkIpv4CidrBlockAssociation.fromMap,
        ),
      ),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryNetworkId: pulumi.decodeOptionalInput(
        map['secondaryNetworkId'],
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
        SecondaryNetworkTimeouts.fromMap,
      ),
    );
  }
}
