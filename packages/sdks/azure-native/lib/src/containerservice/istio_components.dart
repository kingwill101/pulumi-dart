// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_egress_gateway.dart';
import 'istio_ingress_gateway.dart';

/// Istio components configuration.
class const IstioComponents({
  /// Istio egress gateways.
  final pulumi.Input<List<IstioEgressGateway>?>? egressGateways,

  /// Istio ingress gateways.
  final pulumi.Input<List<IstioIngressGateway>?>? ingressGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<IstioEgressGateway>,
            List<Map<String, dynamic>>
          >(
            egressGateways,
            (value) =>
                pulumi.Input.encodeList<
                  IstioEgressGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingressGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<IstioIngressGateway>,
            List<Map<String, dynamic>>
          >(
            ingressGateways,
            (value) =>
                pulumi.Input.encodeList<
                  IstioIngressGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressGateways: pulumi.decodeOptionalInput(
        map['egressGateways'],
        (value) => pulumi.decodeObjectList(value, IstioEgressGateway.fromMap),
      ),
      ingressGateways: pulumi.decodeOptionalInput(
        map['ingressGateways'],
        (value) => pulumi.decodeObjectList(value, IstioIngressGateway.fromMap),
      ),
    );
  }
}
