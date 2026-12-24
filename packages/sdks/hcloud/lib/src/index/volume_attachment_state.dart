// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VolumeAttachment resources.
class const VolumeAttachmentState({
  /// Automount the volume upon attaching it.
  final pulumi.Input<bool?>? automount,

  /// Server to attach the Volume to.
  final pulumi.Input<int?>? serverId,

  /// ID of the Volume.
  final pulumi.Input<int?>? volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automount': ?automount,
      'serverId': ?serverId,
      'volumeId': ?volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automount: pulumi.decodeOptionalInput(
        map['automount'],
        pulumi.decodeBool,
      ),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      volumeId: pulumi.decodeOptionalInput(map['volumeId'], pulumi.decodeInt),
    );
  }
}
