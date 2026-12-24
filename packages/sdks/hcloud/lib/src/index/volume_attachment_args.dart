// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_volume_attachment_volume_attachment_args_doc}
/// The set of arguments for VolumeAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_volume_attachment_volume_attachment_args_doc}
class const VolumeAttachmentArgs({
  /// Automount the volume upon attaching it.
  final pulumi.Input<bool?>? automount,

  /// Server to attach the Volume to.
  required final pulumi.Input<int> serverId,

  /// ID of the Volume.
  required final pulumi.Input<int> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automount': ?automount,
      'serverId': serverId,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automount: pulumi.decodeOptionalInput(
        map['automount'],
        pulumi.decodeBool,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeInt),
    );
  }
}
