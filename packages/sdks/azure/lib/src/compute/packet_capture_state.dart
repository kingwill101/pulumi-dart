// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_capture_filter.dart';
import 'packet_capture_storage_location.dart';

/// Input properties used for looking up and filtering PacketCapture resources.
class const PacketCaptureState({
  /// One or more `filter` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<PacketCaptureFilter>?>? filters,

  /// The number of bytes captured per packet. The remaining bytes are truncated. Defaults to `0` (Entire Packet Captured). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumBytesPerPacket,

  /// Maximum size of the capture in Bytes. Defaults to `1073741824` (1GB). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumBytesPerSession,

  /// The maximum duration of the capture session in seconds. Defaults to `18000` (5 hours). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumCaptureDurationInSeconds,

  /// The name to use for this Network Packet Capture. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Network Watcher. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkWatcherId,

  /// A `storageLocation` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<PacketCaptureStorageLocation?>? storageLocation,

  /// The resource ID of the target Virtual Machine to capture packets from. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<PacketCaptureFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  PacketCaptureFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumBytesPerPacket': ?maximumBytesPerPacket,
      'maximumBytesPerSession': ?maximumBytesPerSession,
      'maximumCaptureDurationInSeconds': ?maximumCaptureDurationInSeconds,
      'name': ?name,
      'networkWatcherId': ?networkWatcherId,
      'storageLocation':
          ?pulumi.Input.mapOptionalInputValue<
            PacketCaptureStorageLocation,
            Map<String, dynamic>
          >(storageLocation, (value) => value.toMap()),
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, PacketCaptureFilter.fromMap),
      ),
      maximumBytesPerPacket: pulumi.decodeOptionalInput(
        map['maximumBytesPerPacket'],
        pulumi.decodeInt,
      ),
      maximumBytesPerSession: pulumi.decodeOptionalInput(
        map['maximumBytesPerSession'],
        pulumi.decodeInt,
      ),
      maximumCaptureDurationInSeconds: pulumi.decodeOptionalInput(
        map['maximumCaptureDurationInSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkWatcherId: pulumi.decodeOptionalInput(
        map['networkWatcherId'],
        pulumi.decodeString,
      ),
      storageLocation: pulumi.decodeOptionalObjectInput(
        map['storageLocation'],
        PacketCaptureStorageLocation.fromMap,
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
