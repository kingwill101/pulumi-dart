// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_reference_patch.dart';

/// ScaleIOPersistentVolumeSource represents a persistent ScaleIO volume
class const ScaleIOPersistentVolumeSourcePatch({
  /// fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Default is "xfs"
  final pulumi.Input<String?>? fsType,

  /// gateway is the host address of the ScaleIO API Gateway.
  final pulumi.Input<String?>? gateway,

  /// protectionDomain is the name of the ScaleIO Protection Domain for the configured storage.
  final pulumi.Input<String?>? protectionDomain,

  /// readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,

  /// secretRef references to the secret for ScaleIO user and other sensitive information. If this is not provided, Login operation will fail.
  final pulumi.Input<SecretReferencePatch?>? secretRef,

  /// sslEnabled is the flag to enable/disable SSL communication with Gateway, default false
  final pulumi.Input<bool?>? sslEnabled,

  /// storageMode indicates whether the storage for a volume should be ThickProvisioned or ThinProvisioned. Default is ThinProvisioned.
  final pulumi.Input<String?>? storageMode,

  /// storagePool is the ScaleIO Storage Pool associated with the protection domain.
  final pulumi.Input<String?>? storagePool,

  /// system is the name of the storage system as configured in ScaleIO.
  final pulumi.Input<String?>? system,

  /// volumeName is the name of a volume already created in the ScaleIO system that is associated with this volume source.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'gateway': ?gateway,
      'protectionDomain': ?protectionDomain,
      'readOnly': ?readOnly,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReferencePatch,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
      'sslEnabled': ?sslEnabled,
      'storageMode': ?storageMode,
      'storagePool': ?storagePool,
      'system': ?system,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      protectionDomain: pulumi.decodeOptionalInput(
        map['protectionDomain'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        SecretReferencePatch.fromMap,
      ),
      sslEnabled: pulumi.decodeOptionalInput(
        map['sslEnabled'],
        pulumi.decodeBool,
      ),
      storageMode: pulumi.decodeOptionalInput(
        map['storageMode'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
