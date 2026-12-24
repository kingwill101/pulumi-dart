// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_patch.dart';

/// Represents a source location of a volume to mount, managed by an external CSI driver
class const CSIVolumeSourcePatch({
  /// driver is the name of the CSI driver that handles this volume. Consult with your admin for the correct name as registered in the cluster.
  final pulumi.Input<String?>? driver,

  /// fsType to mount. Ex. "ext4", "xfs", "ntfs". If not provided, the empty value is passed to the associated CSI driver which will determine the default filesystem to apply.
  final pulumi.Input<String?>? fsType,

  /// nodePublishSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI NodePublishVolume and NodeUnpublishVolume calls. This field is optional, and  may be empty if no secret is required. If the secret object contains more than one secret, all secret references are passed.
  final pulumi.Input<LocalObjectReferencePatch?>? nodePublishSecretRef,

  /// readOnly specifies a read-only configuration for the volume. Defaults to false (read/write).
  final pulumi.Input<bool?>? readOnly,

  /// volumeAttributes stores driver-specific properties that are passed to the CSI driver. Consult your driver's documentation for supported values.
  final pulumi.Input<Map<String, String>?>? volumeAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driver': ?driver,
      'fsType': ?fsType,
      'nodePublishSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            LocalObjectReferencePatch,
            Map<String, dynamic>
          >(nodePublishSecretRef, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'volumeAttributes': ?volumeAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      nodePublishSecretRef: pulumi.decodeOptionalObjectInput(
        map['nodePublishSecretRef'],
        LocalObjectReferencePatch.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      volumeAttributes: pulumi.decodeOptionalInput(
        map['volumeAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
