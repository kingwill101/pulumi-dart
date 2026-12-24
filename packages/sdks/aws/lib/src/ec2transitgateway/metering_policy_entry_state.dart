// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metering_policy_entry_timeouts.dart';

/// Input properties used for looking up and filtering MeteringPolicyEntry resources.
class const MeteringPolicyEntryState({
  /// Destination CIDR block to match. If not specified, all destination CIDR blocks are matched.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// Destination port range to match. If not specified, all destination ports are matched.
  final pulumi.Input<String?>? destinationPortRange,

  /// Destination Transit Gateway attachment ID to match.
  final pulumi.Input<String?>? destinationTransitGatewayAttachmentId,

  /// Destination attachment resource type to match. Valid values are `vpc`, `vpn`, `vpn-concentrator`, `direct-connect-gateway`, `connect`, `peering`, `tgw-peering`, `network-function`, `client-vpn`.
  final pulumi.Input<String?>? destinationTransitGatewayAttachmentType,

  /// The account to charge for matching traffic. Valid values are `source-attachment-owner`, `destination-attachment-owner`, or `transit-gateway-owner`.
  final pulumi.Input<String?>? meteredAccount,

  /// Rule number for this entry. Lower numbers have higher priority. Valid values are between `1` and `32766`.
  final pulumi.Input<int?>? policyRuleNumber,

  /// Protocol number to match (e.g., `6` for TCP, `17` for UDP). If not specified, all protocols are matched.
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Source CIDR block to match. If not specified, all source CIDR blocks are matched.
  final pulumi.Input<String?>? sourceCidrBlock,

  /// Source port range to match. If not specified, all source ports are matched.
  final pulumi.Input<String?>? sourcePortRange,

  /// Source Transit Gateway attachment ID to match.
  final pulumi.Input<String?>? sourceTransitGatewayAttachmentId,

  /// Source attachment resource type to match. Valid values are `vpc`, `vpn`, `vpn-concentrator`, `direct-connect-gateway`, `connect`, `peering`, `tgw-peering`, `network-function`, `client-vpn`.
  final pulumi.Input<String?>? sourceTransitGatewayAttachmentType,
  final pulumi.Input<MeteringPolicyEntryTimeouts?>? timeouts,

  /// EC2 Transit Gateway Metering Policy identifier.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? transitGatewayMeteringPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': ?destinationCidrBlock,
      'destinationPortRange': ?destinationPortRange,
      'destinationTransitGatewayAttachmentId':
          ?destinationTransitGatewayAttachmentId,
      'destinationTransitGatewayAttachmentType':
          ?destinationTransitGatewayAttachmentType,
      'meteredAccount': ?meteredAccount,
      'policyRuleNumber': ?policyRuleNumber,
      'protocol': ?protocol,
      'region': ?region,
      'sourceCidrBlock': ?sourceCidrBlock,
      'sourcePortRange': ?sourcePortRange,
      'sourceTransitGatewayAttachmentId': ?sourceTransitGatewayAttachmentId,
      'sourceTransitGatewayAttachmentType': ?sourceTransitGatewayAttachmentType,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MeteringPolicyEntryTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitGatewayMeteringPolicyId': ?transitGatewayMeteringPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      destinationPortRange: pulumi.decodeOptionalInput(
        map['destinationPortRange'],
        pulumi.decodeString,
      ),
      destinationTransitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['destinationTransitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      destinationTransitGatewayAttachmentType: pulumi.decodeOptionalInput(
        map['destinationTransitGatewayAttachmentType'],
        pulumi.decodeString,
      ),
      meteredAccount: pulumi.decodeOptionalInput(
        map['meteredAccount'],
        pulumi.decodeString,
      ),
      policyRuleNumber: pulumi.decodeOptionalInput(
        map['policyRuleNumber'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceCidrBlock: pulumi.decodeOptionalInput(
        map['sourceCidrBlock'],
        pulumi.decodeString,
      ),
      sourcePortRange: pulumi.decodeOptionalInput(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
      sourceTransitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['sourceTransitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      sourceTransitGatewayAttachmentType: pulumi.decodeOptionalInput(
        map['sourceTransitGatewayAttachmentType'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MeteringPolicyEntryTimeouts.fromMap,
      ),
      transitGatewayMeteringPolicyId: pulumi.decodeOptionalInput(
        map['transitGatewayMeteringPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
