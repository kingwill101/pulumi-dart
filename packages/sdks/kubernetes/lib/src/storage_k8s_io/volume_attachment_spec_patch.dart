// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_attachment_source_patch.dart';

/// VolumeAttachmentSpec is the specification of a VolumeAttachment request.
class const VolumeAttachmentSpecPatch({
  /// attacher indicates the name of the volume driver that MUST handle this request. This is the name returned by GetPluginName().
  final pulumi.Input<String?>? attacher,

  /// nodeName represents the node that the volume should be attached to.
  final pulumi.Input<String?>? nodeName,

  /// source represents the volume that should be attached.
  final pulumi.Input<VolumeAttachmentSourcePatch?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attacher': ?attacher,
      'nodeName': ?nodeName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeAttachmentSourcePatch,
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
        VolumeAttachmentSourcePatch.fromMap,
      ),
    );
  }
}
