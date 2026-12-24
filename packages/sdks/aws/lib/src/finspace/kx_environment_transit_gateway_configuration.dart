// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_environment_transit_gateway_configuration_attachment_network_acl_configuration.dart';

class const KxEnvironmentTransitGatewayConfiguration({
  /// Rules that define how you manage outbound traffic from kdb network to your internal network. Defined below.
  final pulumi.Input<
    List<
      KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfiguration
    >?
  >?
  attachmentNetworkAclConfigurations,

  /// Routing CIDR on behalf of KX environment. It could be any “/26 range in the 100.64.0.0 CIDR space. After providing, it will be added to the customer’s transit gateway routing table so that the traffics could be routed to KX network.
  required final pulumi.Input<String> routableCidrSpace,

  /// Identifier of the transit gateway created by the customer to connect outbound traffics from KX network to your internal network.
  required final pulumi.Input<String> transitGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentNetworkAclConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            attachmentNetworkAclConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routableCidrSpace': routableCidrSpace,
      'transitGatewayId': transitGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentNetworkAclConfigurations: pulumi.decodeOptionalInput(
        map['attachmentNetworkAclConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxEnvironmentTransitGatewayConfigurationAttachmentNetworkAclConfiguration
              .fromMap,
        ),
      ),
      routableCidrSpace: pulumi.decodeInput(
        map['routableCidrSpace'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
