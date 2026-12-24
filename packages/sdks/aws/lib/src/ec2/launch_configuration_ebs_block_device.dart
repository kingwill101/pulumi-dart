// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchConfigurationEbsBlockDevice({
  /// Whether the volume should be destroyed
  /// on instance termination (Default: `true`).
  final pulumi.Input<bool?>? deleteOnTermination,

  /// The name of the device to mount.
  required final pulumi.Input<String> deviceName,

  /// Whether the volume should be encrypted or not. Defaults to `false`.
  final pulumi.Input<bool?>? encrypted,

  /// The amount of provisioned
  /// [IOPS](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-io-characteristics.html).
  /// This must be set with a `volumeType` of `"io1"`.
  final pulumi.Input<int?>? iops,

  /// Whether the device in the block device mapping of the AMI is suppressed.
  final pulumi.Input<bool?>? noDevice,

  /// The Snapshot ID to mount.
  final pulumi.Input<String?>? snapshotId,

  /// The throughput (MiBps) to provision for a `gp3` volume.
  final pulumi.Input<int?>? throughput,

  /// The size of the volume in gigabytes.
  final pulumi.Input<int?>? volumeSize,

  /// The type of volume. Can be `standard`, `gp2`, `gp3`, `st1`, `sc1` or `io1`.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceName': deviceName,
      'encrypted': ?encrypted,
      'iops': ?iops,
      'noDevice': ?noDevice,
      'snapshotId': ?snapshotId,
      'throughput': ?throughput,
      'volumeSize': ?volumeSize,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      noDevice: pulumi.decodeOptionalInput(map['noDevice'], pulumi.decodeBool),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
