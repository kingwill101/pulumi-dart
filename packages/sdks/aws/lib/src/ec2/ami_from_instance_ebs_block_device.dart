// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AmiFromInstanceEbsBlockDevice({
  /// Boolean controlling whether the EBS volumes created to
  /// support each created instance will be deleted once that instance is terminated.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// Path at which the device is exposed to created instances.
  final pulumi.Input<String?>? deviceName,

  /// Boolean controlling whether the created EBS volumes will be encrypted. Can't be used with `snapshotId`.
  final pulumi.Input<bool?>? encrypted,

  /// Number of I/O operations per second the
  /// created volumes will support.
  final pulumi.Input<int?>? iops,

  /// ARN of the Outpost on which the snapshot is stored.
  ///
  /// &gt; **Note:** You can specify `encrypted` or `snapshotId` but not both.
  final pulumi.Input<String?>? outpostArn,

  /// ID of an EBS snapshot that will be used to initialize the created
  /// EBS volumes. If set, the `volumeSize` attribute must be at least as large as the referenced
  /// snapshot.
  final pulumi.Input<String?>? snapshotId,

  /// Throughput that the EBS volume supports, in MiB/s. Only valid for `volumeType` of `gp3`.
  final pulumi.Input<int?>? throughput,

  /// Size of created volumes in GiB.
  /// If `snapshotId` is set and `volumeSize` is omitted then the volume will have the same size
  /// as the selected snapshot.
  final pulumi.Input<int?>? volumeSize,

  /// Type of EBS volume to create. Can be `standard`, `gp2`, `gp3`, `io1`, `io2`, `sc1` or `st1` (Default: `standard`).
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceName': ?deviceName,
      'encrypted': ?encrypted,
      'iops': ?iops,
      'outpostArn': ?outpostArn,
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
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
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
