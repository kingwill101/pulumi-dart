// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressGatewayServiceIngressPath({
  /// Access type for the ingress path.
  required final pulumi.Input<String> accessType,

  /// Endpoint for the ingress path.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessType': accessType, 'endpoint': endpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
