// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_inbound_endpoints_response.dart';
import 'discovered_outbound_endpoints_response.dart';

/// Connection endpoint URL a device can use to connect to a service.
class const DiscoveredMessagingEndpointsResponse({
  /// Set of endpoints to connect to the device.
  final pulumi.Input<Map<String, DiscoveredInboundEndpointsResponse>?>? inbound,

  /// Set of endpoints a device can connect to.
  final pulumi.Input<DiscoveredOutboundEndpointsResponse?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DiscoveredInboundEndpointsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            inbound,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DiscoveredInboundEndpointsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredOutboundEndpointsResponse,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeOptionalInput(
        map['inbound'],
        (value) => pulumi.decodeObjectMap(
          value,
          DiscoveredInboundEndpointsResponse.fromMap,
        ),
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        DiscoveredOutboundEndpointsResponse.fromMap,
      ),
    );
  }
}
