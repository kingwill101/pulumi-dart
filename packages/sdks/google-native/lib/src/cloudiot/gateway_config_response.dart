// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway-related configuration and state.
class const GatewayConfigResponse({
  /// Indicates how to authorize and/or authenticate devices to access the gateway.
  required final pulumi.Input<String> gatewayAuthMethod,

  /// Indicates whether the device is a gateway.
  required final pulumi.Input<String> gatewayType,

  /// [Output only] The ID of the gateway the device accessed most recently.
  required final pulumi.Input<String> lastAccessedGatewayId,

  /// [Output only] The most recent time at which the device accessed the gateway specified in `last_accessed_gateway`.
  required final pulumi.Input<String> lastAccessedGatewayTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayAuthMethod': gatewayAuthMethod,
      'gatewayType': gatewayType,
      'lastAccessedGatewayId': lastAccessedGatewayId,
      'lastAccessedGatewayTime': lastAccessedGatewayTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayAuthMethod: pulumi.decodeInput(
        map['gatewayAuthMethod'],
        pulumi.decodeString,
      ),
      gatewayType: pulumi.decodeInput(map['gatewayType'], pulumi.decodeString),
      lastAccessedGatewayId: pulumi.decodeInput(
        map['lastAccessedGatewayId'],
        pulumi.decodeString,
      ),
      lastAccessedGatewayTime: pulumi.decodeInput(
        map['lastAccessedGatewayTime'],
        pulumi.decodeString,
      ),
    );
  }
}
