// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_status_endpoints_response.dart';
import 'status_config_response.dart';

/// Defines the device status properties.
class const DeviceStatusResponse({
  /// Defines the device status config properties.
  required final pulumi.Input<StatusConfigResponse> config,

  /// Defines the device status for inbound/outbound endpoints.
  required final pulumi.Input<DeviceStatusEndpointsResponse> endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            StatusConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'endpoints':
          pulumi.Input.mapInputValue<
            DeviceStatusEndpointsResponse,
            Map<String, dynamic>
          >(endpoints, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        StatusConfigResponse.fromMap,
      ),
      endpoints: pulumi.decodeObjectInput(
        map['endpoints'],
        DeviceStatusEndpointsResponse.fromMap,
      ),
    );
  }
}
