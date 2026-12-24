// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_reference.dart';

/// Represents storage that is managed by an external CSI volume driver
class const CSIPersistentVolumeSource({
  /// controllerExpandSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI ControllerExpandVolume call. This field is optional, and may be empty if no secret is required. If the secret object contains more than one secret, all secrets are passed.
  final pulumi.Input<SecretReference?>? controllerExpandSecretRef,

  /// controllerPublishSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI ControllerPublishVolume and ControllerUnpublishVolume calls. This field is optional, and may be empty if no secret is required. If the secret object contains more than one secret, all secrets are passed.
  final pulumi.Input<SecretReference?>? controllerPublishSecretRef,

  /// driver is the name of the driver to use for this volume. Required.
  required final pulumi.Input<String> driver,

  /// fsType to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs".
  final pulumi.Input<String?>? fsType,

  /// nodeExpandSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI NodeExpandVolume call. This field is optional, may be omitted if no secret is required. If the secret object contains more than one secret, all secrets are passed.
  final pulumi.Input<SecretReference?>? nodeExpandSecretRef,

  /// nodePublishSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI NodePublishVolume and NodeUnpublishVolume calls. This field is optional, and may be empty if no secret is required. If the secret object contains more than one secret, all secrets are passed.
  final pulumi.Input<SecretReference?>? nodePublishSecretRef,

  /// nodeStageSecretRef is a reference to the secret object containing sensitive information to pass to the CSI driver to complete the CSI NodeStageVolume and NodeStageVolume and NodeUnstageVolume calls. This field is optional, and may be empty if no secret is required. If the secret object contains more than one secret, all secrets are passed.
  final pulumi.Input<SecretReference?>? nodeStageSecretRef,

  /// readOnly value to pass to ControllerPublishVolumeRequest. Defaults to false (read/write).
  final pulumi.Input<bool?>? readOnly,

  /// volumeAttributes of the volume to publish.
  final pulumi.Input<Map<String, String>?>? volumeAttributes,

  /// volumeHandle is the unique volume name returned by the CSI volume plugin’s CreateVolume to refer to the volume on all subsequent calls. Required.
  required final pulumi.Input<String> volumeHandle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controllerExpandSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReference,
            Map<String, dynamic>
          >(controllerExpandSecretRef, (value) => value.toMap()),
      'controllerPublishSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReference,
            Map<String, dynamic>
          >(controllerPublishSecretRef, (value) => value.toMap()),
      'driver': driver,
      'fsType': ?fsType,
      'nodeExpandSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReference,
            Map<String, dynamic>
          >(nodeExpandSecretRef, (value) => value.toMap()),
      'nodePublishSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReference,
            Map<String, dynamic>
          >(nodePublishSecretRef, (value) => value.toMap()),
      'nodeStageSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretReference,
            Map<String, dynamic>
          >(nodeStageSecretRef, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'volumeAttributes': ?volumeAttributes,
      'volumeHandle': volumeHandle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controllerExpandSecretRef: pulumi.decodeOptionalObjectInput(
        map['controllerExpandSecretRef'],
        SecretReference.fromMap,
      ),
      controllerPublishSecretRef: pulumi.decodeOptionalObjectInput(
        map['controllerPublishSecretRef'],
        SecretReference.fromMap,
      ),
      driver: pulumi.decodeInput(map['driver'], pulumi.decodeString),
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      nodeExpandSecretRef: pulumi.decodeOptionalObjectInput(
        map['nodeExpandSecretRef'],
        SecretReference.fromMap,
      ),
      nodePublishSecretRef: pulumi.decodeOptionalObjectInput(
        map['nodePublishSecretRef'],
        SecretReference.fromMap,
      ),
      nodeStageSecretRef: pulumi.decodeOptionalObjectInput(
        map['nodeStageSecretRef'],
        SecretReference.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      volumeAttributes: pulumi.decodeOptionalInput(
        map['volumeAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeHandle: pulumi.decodeInput(
        map['volumeHandle'],
        pulumi.decodeString,
      ),
    );
  }
}
