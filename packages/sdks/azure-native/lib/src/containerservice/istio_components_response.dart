// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_egress_gateway_response.dart';
import 'istio_ingress_gateway_response.dart';

/// Istio components configuration.
class const IstioComponentsResponse({
  /// Istio egress gateways.
  final pulumi.Input<List<IstioEgressGatewayResponse>?>? egressGateways,

  /// Istio ingress gateways.
  final pulumi.Input<List<IstioIngressGatewayResponse>?>? ingressGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<IstioEgressGatewayResponse>,
            List<Map<String, dynamic>>
          >(
            egressGateways,
            (value) =>
                pulumi.Input.encodeList<
                  IstioEgressGatewayResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingressGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<IstioIngressGatewayResponse>,
            List<Map<String, dynamic>>
          >(
            ingressGateways,
            (value) =>
                pulumi.Input.encodeList<
                  IstioIngressGatewayResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressGateways: pulumi.decodeOptionalInput(
        map['egressGateways'],
        (value) =>
            pulumi.decodeObjectList(value, IstioEgressGatewayResponse.fromMap),
      ),
      ingressGateways: pulumi.decodeOptionalInput(
        map['ingressGateways'],
        (value) =>
            pulumi.decodeObjectList(value, IstioIngressGatewayResponse.fromMap),
      ),
    );
  }
}
