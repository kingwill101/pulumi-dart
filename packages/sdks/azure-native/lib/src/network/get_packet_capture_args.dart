// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_packet_capture_args_doc}
/// Arguments for getPacketCapture.
/// {@endtemplate}
/// {@macro pulumi_network_get_packet_capture_args_doc}
class const GetPacketCaptureArgs({
  /// The name of the network watcher.
  required final pulumi.Input<String> networkWatcherName,

  /// The name of the packet capture session.
  required final pulumi.Input<String> packetCaptureName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkWatcherName': networkWatcherName,
      'packetCaptureName': packetCaptureName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkWatcherName: pulumi.decodeInput(
        map['networkWatcherName'],
        pulumi.decodeString,
      ),
      packetCaptureName: pulumi.decodeInput(
        map['packetCaptureName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
