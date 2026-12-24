// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_volume_attachment_volume_attachment_args_doc}
/// The set of arguments for VolumeAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2_volume_attachment_volume_attachment_args_doc}
class const VolumeAttachmentArgs({
  /// Device name to expose to the instance (for example, `/dev/sdh` or `xvdh`). See [Device Naming on Linux Instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/device_naming.html#available-ec2-device-names) and [Device Naming on Windows Instances](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/device_naming.html#available-ec2-device-names) for more information.
  required final pulumi.Input<String> deviceName,

  /// Whether to force the volume to detach. Useful if previous attempts failed, but use this option only as a last resort, as this can result in **data loss**. See [Detaching an Amazon EBS Volume from an Instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-detaching-volume.html) for more information.
  final pulumi.Input<bool?>? forceDetach,

  /// ID of the Instance to attach to.
  required final pulumi.Input<String> instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to skip detaching the volume from the instance to which it is attached at destroy time, and instead just remove the attachment from this provider state. This is useful when destroying an instance which has volumes created by some other means attached.
  final pulumi.Input<bool?>? skipDestroy,

  /// Whether to ensure that the target instance is stopped before trying to detach the volume. Stops the instance, if it is not already stopped.
  final pulumi.Input<bool?>? stopInstanceBeforeDetaching,

  /// ID of the Volume to be attached.
  required final pulumi.Input<String> volumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'forceDetach': ?forceDetach,
      'instanceId': instanceId,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'stopInstanceBeforeDetaching': ?stopInstanceBeforeDetaching,
      'volumeId': volumeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      forceDetach: pulumi.decodeOptionalInput(
        map['forceDetach'],
        pulumi.decodeBool,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      stopInstanceBeforeDetaching: pulumi.decodeOptionalInput(
        map['stopInstanceBeforeDetaching'],
        pulumi.decodeBool,
      ),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
    );
  }
}
