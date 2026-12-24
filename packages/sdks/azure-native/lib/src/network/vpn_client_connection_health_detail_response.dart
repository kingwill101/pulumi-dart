// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VPN client connection health detail.
class const VpnClientConnectionHealthDetailResponse({
  /// The egress bytes per second.
  required final pulumi.Input<double> egressBytesTransferred,

  /// The egress packets per second.
  required final pulumi.Input<double> egressPacketsTransferred,

  /// The ingress bytes per second.
  required final pulumi.Input<double> ingressBytesTransferred,

  /// The ingress packets per second.
  required final pulumi.Input<double> ingressPacketsTransferred,

  /// The max band width.
  required final pulumi.Input<double> maxBandwidth,

  /// The max packets transferred per second.
  required final pulumi.Input<double> maxPacketsPerSecond,

  /// The assigned private Ip of a connected vpn client.
  required final pulumi.Input<String> privateIpAddress,

  /// The public Ip of a connected vpn client.
  required final pulumi.Input<String> publicIpAddress,

  /// The duration time of a connected vpn client.
  required final pulumi.Input<double> vpnConnectionDuration,

  /// The vpn client Id.
  required final pulumi.Input<String> vpnConnectionId,

  /// The start time of a connected vpn client.
  required final pulumi.Input<String> vpnConnectionTime,

  /// The user name of a connected vpn client.
  required final pulumi.Input<String> vpnUserName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressBytesTransferred': egressBytesTransferred,
      'egressPacketsTransferred': egressPacketsTransferred,
      'ingressBytesTransferred': ingressBytesTransferred,
      'ingressPacketsTransferred': ingressPacketsTransferred,
      'maxBandwidth': maxBandwidth,
      'maxPacketsPerSecond': maxPacketsPerSecond,
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
      'vpnConnectionDuration': vpnConnectionDuration,
      'vpnConnectionId': vpnConnectionId,
      'vpnConnectionTime': vpnConnectionTime,
      'vpnUserName': vpnUserName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressBytesTransferred: pulumi.decodeInput(
        map['egressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      egressPacketsTransferred: pulumi.decodeInput(
        map['egressPacketsTransferred'],
        pulumi.decodeNumber,
      ),
      ingressBytesTransferred: pulumi.decodeInput(
        map['ingressBytesTransferred'],
        pulumi.decodeNumber,
      ),
      ingressPacketsTransferred: pulumi.decodeInput(
        map['ingressPacketsTransferred'],
        pulumi.decodeNumber,
      ),
      maxBandwidth: pulumi.decodeInput(
        map['maxBandwidth'],
        pulumi.decodeNumber,
      ),
      maxPacketsPerSecond: pulumi.decodeInput(
        map['maxPacketsPerSecond'],
        pulumi.decodeNumber,
      ),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      vpnConnectionDuration: pulumi.decodeInput(
        map['vpnConnectionDuration'],
        pulumi.decodeNumber,
      ),
      vpnConnectionId: pulumi.decodeInput(
        map['vpnConnectionId'],
        pulumi.decodeString,
      ),
      vpnConnectionTime: pulumi.decodeInput(
        map['vpnConnectionTime'],
        pulumi.decodeString,
      ),
      vpnUserName: pulumi.decodeInput(map['vpnUserName'], pulumi.decodeString),
    );
  }
}
