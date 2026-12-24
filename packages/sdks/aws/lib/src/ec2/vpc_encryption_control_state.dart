// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_encryption_control_resource_exclusions.dart';
import 'vpc_encryption_control_timeouts.dart';

/// Input properties used for looking up and filtering VpcEncryptionControl resources.
class const VpcEncryptionControlState({
  /// Whether to exclude Egress-Only Internet Gateways from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? egressOnlyInternetGatewayExclusion,

  /// Whether to exclude Elastic File System (EFS) from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? elasticFileSystemExclusion,

  /// Whether to exclude Internet Gateways from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? internetGatewayExclusion,

  /// Whether to exclude Lambda Functions from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? lambdaExclusion,

  /// Mode to enable for VPC Encryption Control. Valid values are `monitor` or `enforce`.
  final pulumi.Input<String?>? mode,

  /// Whether to exclude NAT Gateways from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? natGatewayExclusion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of exclusions from encryption enforcement. Will be `nil` if `mode` is `monitor`. See `resourceExclusions` below.
  final pulumi.Input<VpcEncryptionControlResourceExclusions?>?
  resourceExclusions,

  /// Encryption enforcement state for peered VPCs.
  final pulumi.Input<String?>? state,

  /// Message providing additional information about the encryption enforcement state.
  final pulumi.Input<String?>? stateMessage,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<VpcEncryptionControlTimeouts?>? timeouts,

  /// Whether to exclude Virtual Private Gateways from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? virtualPrivateGatewayExclusion,

  /// ID of the VPC the VPC Encryption Control is linked to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vpcId,

  /// Whether to exclude VPC Lattice from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? vpcLatticeExclusion,

  /// Whether to exclude peered VPCs from encryption enforcement. Valid values are `disable` or `enable`. Default is `disable`. Only valid when `mode` is `enforce`.
  final pulumi.Input<String?>? vpcPeeringExclusion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressOnlyInternetGatewayExclusion': ?egressOnlyInternetGatewayExclusion,
      'elasticFileSystemExclusion': ?elasticFileSystemExclusion,
      'internetGatewayExclusion': ?internetGatewayExclusion,
      'lambdaExclusion': ?lambdaExclusion,
      'mode': ?mode,
      'natGatewayExclusion': ?natGatewayExclusion,
      'region': ?region,
      'resourceExclusions':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEncryptionControlResourceExclusions,
            Map<String, dynamic>
          >(resourceExclusions, (value) => value.toMap()),
      'state': ?state,
      'stateMessage': ?stateMessage,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEncryptionControlTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'virtualPrivateGatewayExclusion': ?virtualPrivateGatewayExclusion,
      'vpcId': ?vpcId,
      'vpcLatticeExclusion': ?vpcLatticeExclusion,
      'vpcPeeringExclusion': ?vpcPeeringExclusion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressOnlyInternetGatewayExclusion: pulumi.decodeOptionalInput(
        map['egressOnlyInternetGatewayExclusion'],
        pulumi.decodeString,
      ),
      elasticFileSystemExclusion: pulumi.decodeOptionalInput(
        map['elasticFileSystemExclusion'],
        pulumi.decodeString,
      ),
      internetGatewayExclusion: pulumi.decodeOptionalInput(
        map['internetGatewayExclusion'],
        pulumi.decodeString,
      ),
      lambdaExclusion: pulumi.decodeOptionalInput(
        map['lambdaExclusion'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      natGatewayExclusion: pulumi.decodeOptionalInput(
        map['natGatewayExclusion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceExclusions: pulumi.decodeOptionalObjectInput(
        map['resourceExclusions'],
        VpcEncryptionControlResourceExclusions.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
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
        VpcEncryptionControlTimeouts.fromMap,
      ),
      virtualPrivateGatewayExclusion: pulumi.decodeOptionalInput(
        map['virtualPrivateGatewayExclusion'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcLatticeExclusion: pulumi.decodeOptionalInput(
        map['vpcLatticeExclusion'],
        pulumi.decodeString,
      ),
      vpcPeeringExclusion: pulumi.decodeOptionalInput(
        map['vpcPeeringExclusion'],
        pulumi.decodeString,
      ),
    );
  }
}
