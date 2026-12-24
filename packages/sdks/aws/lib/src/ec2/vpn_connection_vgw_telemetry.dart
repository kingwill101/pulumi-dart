// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnConnectionVgwTelemetry({
  /// Number of accepted routes.
  final pulumi.Input<int?>? acceptedRouteCount,

  /// ARN of the VPN tunnel endpoint certificate.
  final pulumi.Input<String?>? certificateArn,

  /// Date and time of the last change in status.
  final pulumi.Input<String?>? lastStatusChange,

  /// Internet-routable IP address of the virtual private gateway's outside interface.
  final pulumi.Input<String?>? outsideIpAddress,

  /// Status of the VPN tunnel.
  final pulumi.Input<String?>? status,

  /// If an error occurs, a description of the error.
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedRouteCount': ?acceptedRouteCount,
      'certificateArn': ?certificateArn,
      'lastStatusChange': ?lastStatusChange,
      'outsideIpAddress': ?outsideIpAddress,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedRouteCount: pulumi.decodeOptionalInput(
        map['acceptedRouteCount'],
        pulumi.decodeInt,
      ),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      lastStatusChange: pulumi.decodeOptionalInput(
        map['lastStatusChange'],
        pulumi.decodeString,
      ),
      outsideIpAddress: pulumi.decodeOptionalInput(
        map['outsideIpAddress'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
