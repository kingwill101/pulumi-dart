// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_gateway_config_backend_config.dart';

class const ApiConfigGatewayConfig({
  /// Backend settings that are applied to all backends of the Gateway.
  /// Structure is documented below.
  required final pulumi.Input<ApiConfigGatewayConfigBackendConfig>
  backendConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfig':
          pulumi.Input.mapInputValue<
            ApiConfigGatewayConfigBackendConfig,
            Map<String, dynamic>
          >(backendConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendConfig: pulumi.decodeObjectInput(
        map['backendConfig'],
        ApiConfigGatewayConfigBackendConfig.fromMap,
      ),
    );
  }
}
