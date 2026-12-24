// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_packet_capture_filter.dart';
import 'scale_set_packet_capture_machine_scope.dart';
import 'scale_set_packet_capture_storage_location.dart';

/// {@template pulumi_compute_scale_set_packet_capture_scale_set_packet_capture_args_doc}
/// The set of arguments for ScaleSetPacketCapture.
/// {@endtemplate}
/// {@macro pulumi_compute_scale_set_packet_capture_scale_set_packet_capture_args_doc}
class const ScaleSetPacketCaptureArgs({
  /// One or more `filter` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<ScaleSetPacketCaptureFilter>?>? filters,

  /// A `machineScope` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ScaleSetPacketCaptureMachineScope?>? machineScope,

  /// The number of bytes captured per packet. The remaining bytes are truncated. Defaults to `0` (Entire Packet Captured). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumBytesPerPacket,

  /// Maximum size of the capture in Bytes. Defaults to `1073741824` (1GB). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumBytesPerSession,

  /// The maximum duration of the capture session in seconds. Defaults to `18000` (5 hours). Changing this forces a new resource to be created.
  final pulumi.Input<int?>? maximumCaptureDurationInSeconds,

  /// The name to use for this Network Packet Capture. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The resource ID of the Network Watcher. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkWatcherId,

  /// A `storageLocation` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ScaleSetPacketCaptureStorageLocation>
  storageLocation,

  /// The resource ID of the Virtual Machine Scale Set to capture packets from. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineScaleSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleSetPacketCaptureFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleSetPacketCaptureFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineScope':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleSetPacketCaptureMachineScope,
            Map<String, dynamic>
          >(machineScope, (value) => value.toMap()),
      'maximumBytesPerPacket': ?maximumBytesPerPacket,
      'maximumBytesPerSession': ?maximumBytesPerSession,
      'maximumCaptureDurationInSeconds': ?maximumCaptureDurationInSeconds,
      'name': ?name,
      'networkWatcherId': networkWatcherId,
      'storageLocation':
          pulumi.Input.mapInputValue<
            ScaleSetPacketCaptureStorageLocation,
            Map<String, dynamic>
          >(storageLocation, (value) => value.toMap()),
      'virtualMachineScaleSetId': virtualMachineScaleSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, ScaleSetPacketCaptureFilter.fromMap),
      ),
      machineScope: pulumi.decodeOptionalObjectInput(
        map['machineScope'],
        ScaleSetPacketCaptureMachineScope.fromMap,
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
      networkWatcherId: pulumi.decodeInput(
        map['networkWatcherId'],
        pulumi.decodeString,
      ),
      storageLocation: pulumi.decodeObjectInput(
        map['storageLocation'],
        ScaleSetPacketCaptureStorageLocation.fromMap,
      ),
      virtualMachineScaleSetId: pulumi.decodeInput(
        map['virtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
