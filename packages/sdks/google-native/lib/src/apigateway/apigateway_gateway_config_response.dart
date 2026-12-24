// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_backend_config_response.dart';

/// Configuration settings for Gateways.
class const ApigatewayGatewayConfigResponse({
  /// Backend settings that are applied to all backends of the Gateway.
  required final pulumi.Input<ApigatewayBackendConfigResponse> backendConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendConfig':
          pulumi.Input.mapInputValue<
            ApigatewayBackendConfigResponse,
            Map<String, dynamic>
          >(backendConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendConfig: pulumi.decodeObjectInput(
        map['backendConfig'],
        ApigatewayBackendConfigResponse.fromMap,
      ),
    );
  }
}
