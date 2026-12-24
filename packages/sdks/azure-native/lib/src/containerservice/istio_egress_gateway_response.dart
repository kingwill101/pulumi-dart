// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Istio egress gateway configuration.
class const IstioEgressGatewayResponse({
  /// Whether to enable the egress gateway.
  required final pulumi.Input<bool> enabled,

  /// Name of the gateway configuration custom resource for the Istio add-on egress gateway. Must be specified when enabling the Istio egress gateway. Must be deployed in the same namespace that the Istio egress gateway will be deployed in.
  final pulumi.Input<String?>? gatewayConfigurationName,

  /// Name of the Istio add-on egress gateway.
  required final pulumi.Input<String> name,

  /// Namespace that the Istio add-on egress gateway should be deployed in. If unspecified, the default is aks-istio-egress.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'gatewayConfigurationName': ?gatewayConfigurationName,
      'name': name,
      'namespace': ?namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      gatewayConfigurationName: pulumi.decodeOptionalInput(
        map['gatewayConfigurationName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
