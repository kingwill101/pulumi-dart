// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_status_endpoint_response.dart';

/// Defines the device status for inbound/outbound endpoints.
class const DeviceStatusEndpointsResponse({
  /// KeyValue pair representing status of inbound endpoints.
  required final pulumi.Input<Map<String, DeviceStatusEndpointResponse>>
  inbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          pulumi.Input.mapInputValue<
            Map<String, DeviceStatusEndpointResponse>,
            Map<String, Map<String, dynamic>>
          >(
            inbound,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeviceStatusEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeInput(
        map['inbound'],
        (value) =>
            pulumi.decodeObjectMap(value, DeviceStatusEndpointResponse.fromMap),
      ),
    );
  }
}
