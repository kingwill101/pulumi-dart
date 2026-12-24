// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_inbound_endpoints.dart';
import 'discovered_outbound_endpoints.dart';

/// Connection endpoint URL a device can use to connect to a service.
class const DiscoveredMessagingEndpoints({
  /// Set of endpoints to connect to the device.
  final pulumi.Input<Map<String, DiscoveredInboundEndpoints>?>? inbound,

  /// Set of endpoints a device can connect to.
  final pulumi.Input<DiscoveredOutboundEndpoints?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DiscoveredInboundEndpoints>,
            Map<String, Map<String, dynamic>>
          >(
            inbound,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DiscoveredInboundEndpoints,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            DiscoveredOutboundEndpoints,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeOptionalInput(
        map['inbound'],
        (value) =>
            pulumi.decodeObjectMap(value, DiscoveredInboundEndpoints.fromMap),
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        DiscoveredOutboundEndpoints.fromMap,
      ),
    );
  }
}
