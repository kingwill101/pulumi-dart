// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_pool_response.dart';
import 'application_gateway_backend_health_http_settings_response.dart';

/// Result data returned by getApplicationGatewayBackendHealthOnDemand.
class const GetApplicationGatewayBackendHealthOnDemandResult({
  /// Reference to an ApplicationGatewayBackendAddressPool resource.
  final ApplicationGatewayBackendAddressPoolResponse? backendAddressPool,

  /// Application gateway BackendHealthHttp settings.
  final ApplicationGatewayBackendHealthHttpSettingsResponse?
  backendHealthHttpSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool': ?backendAddressPool?.toMap(),
      'backendHealthHttpSettings': ?backendHealthHttpSettings?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeNullableObject(
        map['backendAddressPool'],
        ApplicationGatewayBackendAddressPoolResponse.fromMap,
      ),
      backendHealthHttpSettings: pulumi.decodeNullableObject(
        map['backendHealthHttpSettings'],
        ApplicationGatewayBackendHealthHttpSettingsResponse.fromMap,
      ),
    );
  }
}
