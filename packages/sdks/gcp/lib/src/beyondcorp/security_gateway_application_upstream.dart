// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_application_upstream_egress_policy.dart';
import 'security_gateway_application_upstream_external.dart';
import 'security_gateway_application_upstream_network.dart';
import 'security_gateway_application_upstream_proxy_protocol.dart';

class const SecurityGatewayApplicationUpstream({
  /// Optional. Routing policy information.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayApplicationUpstreamEgressPolicy?>?
  egressPolicy,

  /// List of the external endpoints to forward traffic to.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayApplicationUpstreamExternal?>? external,

  /// Network to forward traffic to.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayApplicationUpstreamNetwork?>? network,

  /// Shared proxy configuration for all apps.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayApplicationUpstreamProxyProtocol?>?
  proxyProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamEgressPolicy,
            Map<String, dynamic>
          >(egressPolicy, (value) => value.toMap()),
      'external':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamExternal,
            Map<String, dynamic>
          >(external, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'proxyProtocol':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayApplicationUpstreamProxyProtocol,
            Map<String, dynamic>
          >(proxyProtocol, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressPolicy: pulumi.decodeOptionalObjectInput(
        map['egressPolicy'],
        SecurityGatewayApplicationUpstreamEgressPolicy.fromMap,
      ),
      external: pulumi.decodeOptionalObjectInput(
        map['external'],
        SecurityGatewayApplicationUpstreamExternal.fromMap,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        SecurityGatewayApplicationUpstreamNetwork.fromMap,
      ),
      proxyProtocol: pulumi.decodeOptionalObjectInput(
        map['proxyProtocol'],
        SecurityGatewayApplicationUpstreamProxyProtocol.fromMap,
      ),
    );
  }
}
