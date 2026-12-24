// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_block_public_access_exclusion_timeouts.dart';

/// {@template pulumi_ec2_vpc_block_public_access_exclusion_vpc_block_public_access_exclusion_args_doc}
/// The set of arguments for VpcBlockPublicAccessExclusion.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_block_public_access_exclusion_vpc_block_public_access_exclusion_args_doc}
class const VpcBlockPublicAccessExclusionArgs({
  /// Mode of exclusion from Block Public Access. The allowed values are `allow-egress` and `allow-bidirectional`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> internetGatewayExclusionMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the subnet to which this exclusion applies. Either this or the vpcId needs to be provided.
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the exclusion. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<VpcBlockPublicAccessExclusionTimeouts?>? timeouts,

  /// ID of the VPC to which this exclusion applies. Either this or the subnetId needs to be provided.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGatewayExclusionMode': internetGatewayExclusionMode,
      'region': ?region,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcBlockPublicAccessExclusionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGatewayExclusionMode: pulumi.decodeInput(
        map['internetGatewayExclusionMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcBlockPublicAccessExclusionTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
