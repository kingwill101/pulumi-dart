// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchConfigurationEbsBlockDevice({
  /// Whether the EBS Volume will be deleted on instance termination.
  required final pulumi.Input<bool> deleteOnTermination,

  /// Name of the device.
  required final pulumi.Input<String> deviceName,

  /// Whether the volume is Encrypted.
  required final pulumi.Input<bool> encrypted,

  /// Provisioned IOPs of the volume.
  required final pulumi.Input<int> iops,

  /// Whether the device in the block device mapping of the AMI is suppressed.
  required final pulumi.Input<bool> noDevice,

  /// Snapshot ID of the mount.
  required final pulumi.Input<String> snapshotId,

  /// Throughput of the volume.
  required final pulumi.Input<int> throughput,

  /// Size of the volume.
  required final pulumi.Input<int> volumeSize,

  /// Type of the volume.
  required final pulumi.Input<String> volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': deleteOnTermination,
      'deviceName': deviceName,
      'encrypted': encrypted,
      'iops': iops,
      'noDevice': noDevice,
      'snapshotId': snapshotId,
      'throughput': throughput,
      'volumeSize': volumeSize,
      'volumeType': volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeBool),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      noDevice: pulumi.decodeInput(map['noDevice'], pulumi.decodeBool),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
      throughput: pulumi.decodeInput(map['throughput'], pulumi.decodeInt),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
