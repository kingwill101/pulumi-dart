// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bind_options_response.dart';
import 'tmpfs_options_response.dart';
import 'volume_options_response.dart';

class VolumeDefinitionResponse {
  /// Bind Options of the mount
  final pulumi.Input<BindOptionsResponse?>? bind;

  /// Consistency of the volume
  final pulumi.Input<String?>? consistency;

  /// Indicate whether to mount volume as readOnly. Default value for this is false.
  final pulumi.Input<bool?>? readOnly;

  /// Source of the mount. For bind mounts this is the host path.
  final pulumi.Input<String?>? source;

  /// Target of the mount. For bind mounts this is the path in the container.
  final pulumi.Input<String?>? target;

  /// tmpfs option of the mount
  final pulumi.Input<TmpfsOptionsResponse?>? tmpfs;

  /// Type of Volume Definition. Possible Values: bind,volume,tmpfs,npipe
  final pulumi.Input<String?>? type;

  /// Volume Options of the mount
  final pulumi.Input<VolumeOptionsResponse?>? volume;

  /// Creates a new [VolumeDefinitionResponse].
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
    pulumi.Input<String?>? type,
    this.volume,
  }) : type = type ?? pulumi.Input.fromValue('bind');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bind':
          ?pulumi.Input.mapOptionalInputValue<
            BindOptionsResponse,
            Map<String, dynamic>
          >(bind, (value) => value.toMap()),
      'consistency': ?consistency,
      'readOnly': ?readOnly,
      'source': ?source,
      'target': ?target,
      'tmpfs':
          ?pulumi.Input.mapOptionalInputValue<
            TmpfsOptionsResponse,
            Map<String, dynamic>
          >(tmpfs, (value) => value.toMap()),
      'type': ?type,
      'volume':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeOptionsResponse,
            Map<String, dynamic>
          >(volume, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bind: pulumi.decodeOptionalObjectInput(
        map['bind'],
        BindOptionsResponse.fromMap,
      ),
      consistency: pulumi.decodeOptionalInput(
        map['consistency'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      tmpfs: pulumi.decodeOptionalObjectInput(
        map['tmpfs'],
        TmpfsOptionsResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      volume: pulumi.decodeOptionalObjectInput(
        map['volume'],
        VolumeOptionsResponse.fromMap,
      ),
    );
  }
}
