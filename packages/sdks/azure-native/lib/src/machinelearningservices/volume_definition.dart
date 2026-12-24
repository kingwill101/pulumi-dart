// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bind_options.dart';
import 'tmpfs_options.dart';
import 'volume_options.dart';

class VolumeDefinition {
  /// Bind Options of the mount
  final pulumi.Input<BindOptions?>? bind;

  /// Consistency of the volume
  final pulumi.Input<String?>? consistency;

  /// Indicate whether to mount volume as readOnly. Default value for this is false.
  final pulumi.Input<bool?>? readOnly;

  /// Source of the mount. For bind mounts this is the host path.
  final pulumi.Input<String?>? source;

  /// Target of the mount. For bind mounts this is the path in the container.
  final pulumi.Input<String?>? target;

  /// tmpfs option of the mount
  final pulumi.Input<TmpfsOptions?>? tmpfs;

  /// Type of Volume Definition. Possible Values: bind,volume,tmpfs,npipe
  final pulumi.Input<dynamic>? type;

  /// Volume Options of the mount
  final pulumi.Input<VolumeOptions?>? volume;

  /// Creates a new [VolumeDefinition].
  /// [bind] Bind Options of the mount
  /// [consistency] Consistency of the volume
  /// [readOnly] Indicate whether to mount volume as readOnly. Default value for this is false.
  /// [source] Source of the mount. For bind mounts this is the host path.
  /// [target] Target of the mount. For bind mounts this is the path in the container.
  /// [tmpfs] tmpfs option of the mount
  /// [type] Type of Volume Definition. Possible Values: bind,volume,tmpfs,npipe
  /// [volume] Volume Options of the mount
  new({
    this.bind,
    this.consistency,
    this.readOnly,
    this.source,
    this.target,
    this.tmpfs,
    pulumi.Input<dynamic>? type,
    this.volume,
  }) : type = type ?? pulumi.Input.fromValue('bind');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bind':
          ?pulumi.Input.mapOptionalInputValue<
            BindOptions,
            Map<String, dynamic>
          >(bind, (value) => value.toMap()),
      'consistency': ?consistency,
      'readOnly': ?readOnly,
      'source': ?source,
      'target': ?target,
      'tmpfs':
          ?pulumi.Input.mapOptionalInputValue<
            TmpfsOptions,
            Map<String, dynamic>
          >(tmpfs, (value) => value.toMap()),
      'type': ?type,
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeOptions,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bind: pulumi.decodeOptionalObjectInput(map['bind'], BindOptions.fromMap),
      consistency: pulumi.decodeOptionalInput(
        map['consistency'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      tmpfs: pulumi.decodeOptionalObjectInput(
        map['tmpfs'],
        TmpfsOptions.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        VolumeOptions.fromMap,
      ),
    );
  }
}
