// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_endpoints_response.dart';
import 'outbound_endpoints_response.dart';

/// Connection endpoint URL a device can use to connect to a service.
class const MessagingEndpointsResponse({
  /// Set of endpoints to connect to the device.
  final pulumi.Input<Map<String, InboundEndpointsResponse>?>? inbound,

  /// Set of endpoints a device can connect to.
  final pulumi.Input<OutboundEndpointsResponse?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, InboundEndpointsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            inbound,
            (value) =>
                pulumi.Input.encodeMapValues<
                  InboundEndpointsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            OutboundEndpointsResponse,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeOptionalInput(
        map['inbound'],
        (value) =>
            pulumi.decodeObjectMap(value, InboundEndpointsResponse.fromMap),
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        OutboundEndpointsResponse.fromMap,
      ),
    );
  }
}
