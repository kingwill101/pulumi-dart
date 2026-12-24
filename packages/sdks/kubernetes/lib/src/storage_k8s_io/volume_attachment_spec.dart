// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_attachment_source.dart';

/// VolumeAttachmentSpec is the specification of a VolumeAttachment request.
class const VolumeAttachmentSpec({
  /// attacher indicates the name of the volume driver that MUST handle this request. This is the name returned by GetPluginName().
  required final pulumi.Input<String> attacher,

  /// nodeName represents the node that the volume should be attached to.
  required final pulumi.Input<String> nodeName,

  /// source represents the volume that should be attached.
  required final pulumi.Input<VolumeAttachmentSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attacher': attacher,
      'nodeName': nodeName,
      'source':
          pulumi.Input.mapInputValue<
            VolumeAttachmentSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attacher: pulumi.decodeInput(map['attacher'], pulumi.decodeString),
      nodeName: pulumi.decodeInput(map['nodeName'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        VolumeAttachmentSource.fromMap,
      ),
    );
  }
}
