// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceEbsBlockDevice({
  /// If the root block device will be deleted on termination.
  required final pulumi.Input<bool> deleteOnTermination,

  /// Physical name of the device.
  required final pulumi.Input<String> deviceName,

  /// If the EBS volume is encrypted.
  required final pulumi.Input<bool> encrypted,

  /// `0` If the volume is not a provisioned IOPS image, otherwise the supported IOPS count.
  required final pulumi.Input<int> iops,
  required final pulumi.Input<String> kmsKeyId,

  /// ID of the snapshot.
  required final pulumi.Input<String> snapshotId,

  /// Map of tags assigned to the Instance.
  required final pulumi.Input<Map<String, String>> tags,

  /// Throughput of the volume, in MiB/s.
  required final pulumi.Input<int> throughput,
  required final pulumi.Input<String> volumeId,

  /// Size of the volume, in GiB.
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
      'kmsKeyId': kmsKeyId,
      'snapshotId': snapshotId,
      'tags': tags,
      'throughput': throughput,
      'volumeId': volumeId,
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
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      snapshotId: pulumi.decodeInput(map['snapshotId'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughput: pulumi.decodeInput(map['throughput'], pulumi.decodeInt),
      volumeId: pulumi.decodeInput(map['volumeId'], pulumi.decodeString),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeInt),
      volumeType: pulumi.decodeInput(map['volumeType'], pulumi.decodeString),
    );
  }
}
