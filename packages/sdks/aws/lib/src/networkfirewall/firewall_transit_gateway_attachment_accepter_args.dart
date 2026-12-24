// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_transit_gateway_attachment_accepter_timeouts.dart';

/// {@template pulumi_networkfirewall_firewall_transit_gateway_attachment_accepter_firewall_transit_gateway_attachment_accepter_args_doc}
/// The set of arguments for FirewallTransitGatewayAttachmentAccepter.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_firewall_transit_gateway_attachment_accepter_firewall_transit_gateway_attachment_accepter_args_doc}
class const FirewallTransitGatewayAttachmentAccepterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<FirewallTransitGatewayAttachmentAccepterTimeouts?>?
  timeouts,

  /// Unique identifier of the transit gateway attachment to accept. This ID is returned in the response when creating a transit gateway-attached firewall.
  required final pulumi.Input<String> transitGatewayAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallTransitGatewayAttachmentAccepterTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FirewallTransitGatewayAttachmentAccepterTimeouts.fromMap,
      ),
      transitGatewayAttachmentId: pulumi.decodeInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
