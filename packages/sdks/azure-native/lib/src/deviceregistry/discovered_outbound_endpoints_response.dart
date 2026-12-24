// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_messaging_endpoint_response.dart';

/// Property bag contains the device's outbound endpoints
class const DiscoveredOutboundEndpointsResponse({
  /// Endpoints the device can connect to.
  required final pulumi.Input<Map<String, DeviceMessagingEndpointResponse>>
  assigned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigned':
          pulumi.Input.mapInputValue<
            Map<String, DeviceMessagingEndpointResponse>,
            Map<String, Map<String, dynamic>>
          >(
            assigned,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeviceMessagingEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigned: pulumi.decodeInput(
        map['assigned'],
        (value) => pulumi.decodeObjectMap(
          value,
          DeviceMessagingEndpointResponse.fromMap,
        ),
      ),
    );
  }
}
