// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_messaging_endpoint.dart';

/// Property bag contains the device's outbound endpoints
class const OutboundEndpoints({
  /// Endpoints the device can connect to.
  required final pulumi.Input<Map<String, DeviceMessagingEndpoint>> assigned,

  /// Set of most recently removed endpoints.
  final pulumi.Input<Map<String, DeviceMessagingEndpoint>?>? unassigned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assigned':
          pulumi.Input.mapInputValue<
            Map<String, DeviceMessagingEndpoint>,
            Map<String, Map<String, dynamic>>
          >(
            assigned,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeviceMessagingEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unassigned':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeviceMessagingEndpoint>,
            Map<String, Map<String, dynamic>>
          >(
            unassigned,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeviceMessagingEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigned: pulumi.decodeInput(
        map['assigned'],
        (value) =>
            pulumi.decodeObjectMap(value, DeviceMessagingEndpoint.fromMap),
      ),
      unassigned: pulumi.decodeOptionalInput(
        map['unassigned'],
        (value) =>
            pulumi.decodeObjectMap(value, DeviceMessagingEndpoint.fromMap),
      ),
    );
  }
}
