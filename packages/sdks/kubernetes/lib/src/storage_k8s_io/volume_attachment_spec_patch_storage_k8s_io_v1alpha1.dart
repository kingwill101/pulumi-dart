// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_attachment_source_patch_storage_k8s_io_v1alpha1.dart';

/// VolumeAttachmentSpec is the specification of a VolumeAttachment request.
class const VolumeAttachmentSpecPatchStorageK8sIoV1alpha1({
  /// Attacher indicates the name of the volume driver that MUST handle this request. This is the name returned by GetPluginName().
  final pulumi.Input<String?>? attacher,

  /// The node that the volume should be attached to.
  final pulumi.Input<String?>? nodeName,

  /// Source represents the volume that should be attached.
  final pulumi.Input<VolumeAttachmentSourcePatchStorageK8sIoV1alpha1?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attacher': ?attacher,
      'nodeName': ?nodeName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeAttachmentSourcePatchStorageK8sIoV1alpha1,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attacher: pulumi.decodeOptionalInput(
        map['attacher'],
        pulumi.decodeString,
      ),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        VolumeAttachmentSourcePatchStorageK8sIoV1alpha1.fromMap,
      ),
    );
  }
}
