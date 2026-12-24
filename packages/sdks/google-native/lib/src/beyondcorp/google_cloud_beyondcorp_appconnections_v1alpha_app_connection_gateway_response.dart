// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway represents a user facing component that serves as an entrance to enable connectivity.
class const GoogleCloudBeyondcorpAppconnectionsV1alphaAppConnectionGatewayResponse({
  /// AppGateway name in following format: `projects/{project_id}/locations/{location_id}/appgateways/{gateway_id}`
  required final pulumi.Input<String> appGateway,

  /// Ingress port reserved on the gateways for this AppConnection, if not specified or zero, the default port is 19443.
  required final pulumi.Input<int> ingressPort,

  /// L7 private service connection for this resource.
  required final pulumi.Input<String> l7psc,

  /// The type of hosting used by the gateway.
  required final pulumi.Input<String> type,

  /// Server-defined URI for this resource.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appGateway': appGateway,
      'ingressPort': ingressPort,
      'l7psc': l7psc,
      'type': type,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appGateway: pulumi.decodeInput(map['appGateway'], pulumi.decodeString),
      ingressPort: pulumi.decodeInput(map['ingressPort'], pulumi.decodeInt),
      l7psc: pulumi.decodeInput(map['l7psc'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
