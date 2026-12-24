// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_error_patch_storage_k8s_io_v1alpha1.dart';

/// VolumeAttachmentStatus is the status of a VolumeAttachment request.
class const VolumeAttachmentStatusPatchStorageK8sIoV1alpha1({
  /// The last error encountered during attach operation, if any. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  final pulumi.Input<VolumeErrorPatchStorageK8sIoV1alpha1?>? attachError,

  /// Indicates the volume is successfully attached. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  final pulumi.Input<bool?>? attached,

  /// Upon successful attach, this field is populated with any information returned by the attach operation that must be passed into subsequent WaitForAttach or Mount calls. This field must only be set by the entity completing the attach operation, i.e. the external-attacher.
  final pulumi.Input<Map<String, String>?>? attachmentMetadata,

  /// The last error encountered during detach operation, if any. This field must only be set by the entity completing the detach operation, i.e. the external-attacher.
  final pulumi.Input<VolumeErrorPatchStorageK8sIoV1alpha1?>? detachError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachError':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeErrorPatchStorageK8sIoV1alpha1,
            Map<String, dynamic>
          >(attachError, (value) => value.toMap()),
      'attached': ?attached,
      'attachmentMetadata': ?attachmentMetadata,
      'detachError':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeErrorPatchStorageK8sIoV1alpha1,
            Map<String, dynamic>
          >(detachError, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachError: pulumi.decodeOptionalObjectInput(
        map['attachError'],
        VolumeErrorPatchStorageK8sIoV1alpha1.fromMap,
      ),
      attached: pulumi.decodeOptionalInput(map['attached'], pulumi.decodeBool),
      attachmentMetadata: pulumi.decodeOptionalInput(
        map['attachmentMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      detachError: pulumi.decodeOptionalObjectInput(
        map['detachError'],
        VolumeErrorPatchStorageK8sIoV1alpha1.fromMap,
      ),
    );
  }
}
