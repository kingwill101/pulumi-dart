// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiCustomJobJobSpecWorkerPoolSpecLustreMount({
  /// The name of the Lustre filesystem.
  required final pulumi.Input<String> filesystem,

  /// IP address of the Lustre instance.
  required final pulumi.Input<String> instanceIp,

  /// Destination mount path. The Lustre file system will be mounted for the user under /mnt/lustre/&lt;mount_point&gt;.
  required final pulumi.Input<String> mountPoint,

  /// The unique identifier of the Lustre volume.
  required final pulumi.Input<String> volumeHandle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filesystem': filesystem,
      'instanceIp': instanceIp,
      'mountPoint': mountPoint,
      'volumeHandle': volumeHandle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesystem: pulumi.decodeInput(map['filesystem'], pulumi.decodeString),
      instanceIp: pulumi.decodeInput(map['instanceIp'], pulumi.decodeString),
      mountPoint: pulumi.decodeInput(map['mountPoint'], pulumi.decodeString),
      volumeHandle: pulumi.decodeInput(
        map['volumeHandle'],
        pulumi.decodeString,
      ),
    );
  }
}
