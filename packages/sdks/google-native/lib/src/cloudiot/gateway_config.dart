// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_config_gateway_auth_method.dart';
import 'gateway_config_gateway_type.dart';

/// Gateway-related configuration and state.
class const GatewayConfig({
  /// Indicates how to authorize and/or authenticate devices to access the gateway.
  final pulumi.Input<GatewayConfigGatewayAuthMethod?>? gatewayAuthMethod,

  /// Indicates whether the device is a gateway.
  final pulumi.Input<GatewayConfigGatewayType?>? gatewayType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayAuthMethod':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayConfigGatewayAuthMethod,
            String
          >(gatewayAuthMethod, (value) => value.wireValue),
      'gatewayType':
          ?pulumi.Input.mapOptionalInputValue<GatewayConfigGatewayType, String>(
            gatewayType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayAuthMethod: pulumi.decodeEnumOptionalInput(
        map['gatewayAuthMethod'],
        GatewayConfigGatewayAuthMethod.fromValue,
      ),
      gatewayType: pulumi.decodeEnumOptionalInput(
        map['gatewayType'],
        GatewayConfigGatewayType.fromValue,
      ),
    );
  }
}
