// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_endpoints.dart';
import 'outbound_endpoints.dart';

/// Connection endpoint URL a device can use to connect to a service.
class const MessagingEndpoints({
  /// Set of endpoints to connect to the device.
  final pulumi.Input<Map<String, InboundEndpoints>?>? inbound,

  /// Set of endpoints a device can connect to.
  final pulumi.Input<OutboundEndpoints?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, InboundEndpoints>,
            Map<String, Map<String, dynamic>>
          >(
            inbound,
            (value) =>
                pulumi.Input.encodeMapValues<
                  InboundEndpoints,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            OutboundEndpoints,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inbound: pulumi.decodeOptionalInput(
        map['inbound'],
        (value) => pulumi.decodeObjectMap(value, InboundEndpoints.fromMap),
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        OutboundEndpoints.fromMap,
      ),
    );
  }
}
