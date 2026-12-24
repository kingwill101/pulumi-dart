// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_capture_filter_response.dart';
import 'packet_capture_machine_scope_response.dart';
import 'packet_capture_settings_response.dart';
import 'packet_capture_storage_location_response.dart';

/// Result data returned by getPacketCapture.
class GetPacketCaptureResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Number of bytes captured per packet, the remaining bytes are truncated.
  final double? bytesToCapturePerPacket;

  /// The capture setting holds the 'FileCount', 'FileSizeInBytes', 'SessionTimeLimitInSeconds' values.
  final PacketCaptureSettingsResponse? captureSettings;

  /// This continuous capture is a nullable boolean, which can hold 'null', 'true' or 'false' value. If we do not pass this parameter, it would be consider as 'null', default value is 'null'.
  final bool? continuousCapture;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// A list of packet capture filters.
  final List<PacketCaptureFilterResponse>? filters;

  /// ID of the packet capture operation.
  final String? id;

  /// Name of the packet capture session.
  final String? name;

  /// The provisioning state of the packet capture session.
  final String? provisioningState;

  /// A list of AzureVMSS instances which can be included or excluded to run packet capture. If both included and excluded are empty, then the packet capture will run on all instances of AzureVMSS.
  final PacketCaptureMachineScopeResponse? scope;

  /// The storage location for a packet capture session.
  final PacketCaptureStorageLocationResponse? storageLocation;

  /// The ID of the targeted resource, only AzureVM and AzureVMSS as target type are currently supported.
  final String? target;

  /// Target type of the resource provided.
  final String? targetType;

  /// Maximum duration of the capture session in seconds.
  final int? timeLimitInSeconds;

  /// Maximum size of the capture output.
  final double? totalBytesPerSession;

  /// Creates a new [GetPacketCaptureResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [bytesToCapturePerPacket] Number of bytes captured per packet, the remaining bytes are truncated.
  /// [captureSettings] The capture setting holds the 'FileCount', 'FileSizeInBytes', 'SessionTimeLimitInSeconds' values.
  /// [continuousCapture] This continuous capture is a nullable boolean, which can hold 'null', 'true' or 'false' value. If we do not pass this parameter, it would be consider as 'null', default value is 'null'.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [filters] A list of packet capture filters.
  /// [id] ID of the packet capture operation.
  /// [name] Name of the packet capture session.
  /// [provisioningState] The provisioning state of the packet capture session.
  /// [scope] A list of AzureVMSS instances which can be included or excluded to run packet capture. If both included and excluded are empty, then the packet capture will run on all instances of AzureVMSS.
  /// [storageLocation] The storage location for a packet capture session.
  /// [target] The ID of the targeted resource, only AzureVM and AzureVMSS as target type are currently supported.
  /// [targetType] Target type of the resource provided.
  /// [timeLimitInSeconds] Maximum duration of the capture session in seconds.
  /// [totalBytesPerSession] Maximum size of the capture output.
  new({
    this.azureApiVersion,
    double? bytesToCapturePerPacket,
    this.captureSettings,
    this.continuousCapture,
    this.etag,
    this.filters,
    this.id,
    this.name,
    this.provisioningState,
    this.scope,
    this.storageLocation,
    this.target,
    this.targetType,
    int? timeLimitInSeconds,
    double? totalBytesPerSession,
  }) : bytesToCapturePerPacket = bytesToCapturePerPacket ?? 0,
       timeLimitInSeconds = timeLimitInSeconds ?? 18000,
       totalBytesPerSession = totalBytesPerSession ?? 1.073741824e+09;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'bytesToCapturePerPacket': ?bytesToCapturePerPacket,
      'captureSettings': ?captureSettings?.toMap(),
      'continuousCapture': ?continuousCapture,
      'etag': ?etag,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PacketCaptureFilterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scope': ?scope?.toMap(),
      'storageLocation': ?storageLocation?.toMap(),
      'target': ?target,
      'targetType': ?targetType,
      'timeLimitInSeconds': ?timeLimitInSeconds,
      'totalBytesPerSession': ?totalBytesPerSession,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bytesToCapturePerPacket: pulumi.decodeOptional(
        map['bytesToCapturePerPacket'],
        pulumi.decodeNumber,
      ),
      captureSettings: pulumi.decodeNullableObject(
        map['captureSettings'],
        PacketCaptureSettingsResponse.fromMap,
      ),
      continuousCapture: pulumi.decodeOptional(
        map['continuousCapture'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, PacketCaptureFilterResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeNullableObject(
        map['scope'],
        PacketCaptureMachineScopeResponse.fromMap,
      ),
      storageLocation: pulumi.decodeNullableObject(
        map['storageLocation'],
        PacketCaptureStorageLocationResponse.fromMap,
      ),
      target: pulumi.decodeOptional(map['target'], pulumi.decodeString),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
      timeLimitInSeconds: pulumi.decodeOptional(
        map['timeLimitInSeconds'],
        pulumi.decodeInt,
      ),
      totalBytesPerSession: pulumi.decodeOptional(
        map['totalBytesPerSession'],
        pulumi.decodeNumber,
      ),
    );
  }
}
