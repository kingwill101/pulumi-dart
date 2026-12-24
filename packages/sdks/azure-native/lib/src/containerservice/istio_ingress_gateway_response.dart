// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Istio ingress gateway configuration. For now, we support up to one external ingress gateway named `aks-istio-ingressgateway-external` and one internal ingress gateway named `aks-istio-ingressgateway-internal`.
class const IstioIngressGatewayResponse({
  /// Whether to enable the ingress gateway.
  required final pulumi.Input<bool> enabled,

  /// Mode of an ingress gateway.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
