// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpnConnectionVgwTelemetry({
  /// Number of accepted routes.
  required final pulumi.Input<int> acceptedRouteCount,

  /// Date and time of the last change in status.
  required final pulumi.Input<String> lastStatusChange,

  /// IP address of the virtual private gateway tunnel endpoint.
  required final pulumi.Input<String> outsideIpAddress,

  /// Status of the VPN tunnel.
  required final pulumi.Input<String> status,

  /// Information about the status change.
  required final pulumi.Input<String> statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedRouteCount': acceptedRouteCount,
      'lastStatusChange': lastStatusChange,
      'outsideIpAddress': outsideIpAddress,
      'status': status,
      'statusMessage': statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedRouteCount: pulumi.decodeInput(
        map['acceptedRouteCount'],
        pulumi.decodeInt,
      ),
      lastStatusChange: pulumi.decodeInput(
        map['lastStatusChange'],
        pulumi.decodeString,
      ),
      outsideIpAddress: pulumi.decodeInput(
        map['outsideIpAddress'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
