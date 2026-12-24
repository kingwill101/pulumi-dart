// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_video_model_accel.dart';
import 'domain_devices_video_model_resolution.dart';

class const DomainDevicesVideoModel({
  /// Configures acceleration features for the video device model.
  final pulumi.Input<DomainDevicesVideoModelAccel?>? accel,

  /// Configures the blob attribute for the video device model.
  final pulumi.Input<String?>? blob,
  final pulumi.Input<String?>? device,

  /// Specifies the Extended Display Identification Data (EDID) for the video device model.
  final pulumi.Input<String?>? edid,

  /// Sets the number of heads for the video device model, which may define multiple display outputs.
  final pulumi.Input<double?>? heads,

  /// Marks the video device as the primary display output for the virtual machine.
  final pulumi.Input<String?>? primary,

  /// Defines the memory allocation for the video device model.
  final pulumi.Input<double?>? ram,

  /// Specifies the resolution settings for the video device model.
  final pulumi.Input<DomainDevicesVideoModelResolution?>? resolution,

  /// Defines the type of video device being configured.
  final pulumi.Input<String?>? type,

  /// Configures the amount of memory allocated for the video graphics array (VGA) for the video device model.
  final pulumi.Input<double?>? vgaMem,

  /// Specifies the video RAM allocation for the video device model.
  final pulumi.Input<double?>? vram,

  /// Specifies the 64-bit video RAM configuration for the video device model.
  final pulumi.Input<double?>? vram64,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accel':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVideoModelAccel,
            Map<String, dynamic>
          >(accel, (value) => value.toMap()),
      'blob': ?blob,
      'device': ?device,
      'edid': ?edid,
      'heads': ?heads,
      'primary': ?primary,
      'ram': ?ram,
      'resolution':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesVideoModelResolution,
            Map<String, dynamic>
          >(resolution, (value) => value.toMap()),
      'type': ?type,
      'vgaMem': ?vgaMem,
      'vram': ?vram,
      'vram64': ?vram64,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accel: pulumi.decodeOptionalObjectInput(
        map['accel'],
        DomainDevicesVideoModelAccel.fromMap,
      ),
      blob: pulumi.decodeOptionalInput(map['blob'], pulumi.decodeString),
      device: pulumi.decodeOptionalInput(map['device'], pulumi.decodeString),
      edid: pulumi.decodeOptionalInput(map['edid'], pulumi.decodeString),
      heads: pulumi.decodeOptionalInput(map['heads'], pulumi.decodeNumber),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeString),
      ram: pulumi.decodeOptionalInput(map['ram'], pulumi.decodeNumber),
      resolution: pulumi.decodeOptionalObjectInput(
        map['resolution'],
        DomainDevicesVideoModelResolution.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vgaMem: pulumi.decodeOptionalInput(map['vgaMem'], pulumi.decodeNumber),
      vram: pulumi.decodeOptionalInput(map['vram'], pulumi.decodeNumber),
      vram64: pulumi.decodeOptionalInput(map['vram64'], pulumi.decodeNumber),
    );
  }
}
