// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskIoTune({
  /// Specifies the name of the group for tuning parameters, organizing settings related to disk I/O performance.
  final pulumi.Input<String?>? groupName,

  /// Sets the maximum number of read bytes per second for the disk, regulating its data throughput.
  final pulumi.Input<double?>? readBytesSec,

  /// Configures the maximum read bytes per second limit, further controlling the disk's data transfer rate.
  final pulumi.Input<double?>? readBytesSecMax,

  /// Defines the length of maximum read bytes per second setting, detailing how long this limit is effective.
  final pulumi.Input<double?>? readBytesSecMaxLength,

  /// Specifies the maximum number of read I/O operations per second for the disk, controlling its responsiveness.
  final pulumi.Input<double?>? readIopsSec,

  /// Sets the upper limit for read IOPS on the disk, refining its input/output performance.
  final pulumi.Input<double?>? readIopsSecMax,

  /// Configures the effective duration for the maximum read IOPS limit.
  final pulumi.Input<double?>? readIopsSecMaxLength,

  /// Defines the size-related performance in IOPS for the disk, optimizing access based on data size.
  final pulumi.Input<double?>? sizeIopsSec,

  /// Sets the overall maximum bytes transfer rate for all operations on the disk.
  final pulumi.Input<double?>? totalBytesSec,

  /// Specifies the maximum limit on total bytes per second across all I/O operations for the disk.
  final pulumi.Input<double?>? totalBytesSecMax,

  /// Describes the duration that the maximum total bytes per second setting is enforced on the disk.
  final pulumi.Input<double?>? totalBytesSecMaxLength,

  /// Configures the overall maximum IOPS for the disk, controlling the number of operations performed over time.
  final pulumi.Input<double?>? totalIopsSec,

  /// Sets the maximum IOPS limit for all operations handled by the disk.
  final pulumi.Input<double?>? totalIopsSecMax,

  /// Defines how long the total IOPS limit is maintained during operations on the disk.
  final pulumi.Input<double?>? totalIopsSecMaxLength,

  /// Configures the maximum number of bytes written per second for the disk, managing data output rates.
  final pulumi.Input<double?>? writeBytesSec,

  /// Sets the maximum write bytes per second limit, controlling the disk's writing capability.
  final pulumi.Input<double?>? writeBytesSecMax,

  /// Specifies the effective length for the maximum write bytes per second setting.
  final pulumi.Input<double?>? writeBytesSecMaxLength,

  /// Defines the maximum number of write I/O operations per second for the disk, influencing its performance.
  final pulumi.Input<double?>? writeIopsSec,

  /// Sets the upper limit for write IOPS on the disk, adjusting its output operations.
  final pulumi.Input<double?>? writeIopsSecMax,

  /// Configures the effective duration for the maximum write IOPS limit.
  final pulumi.Input<double?>? writeIopsSecMaxLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': ?groupName,
      'readBytesSec': ?readBytesSec,
      'readBytesSecMax': ?readBytesSecMax,
      'readBytesSecMaxLength': ?readBytesSecMaxLength,
      'readIopsSec': ?readIopsSec,
      'readIopsSecMax': ?readIopsSecMax,
      'readIopsSecMaxLength': ?readIopsSecMaxLength,
      'sizeIopsSec': ?sizeIopsSec,
      'totalBytesSec': ?totalBytesSec,
      'totalBytesSecMax': ?totalBytesSecMax,
      'totalBytesSecMaxLength': ?totalBytesSecMaxLength,
      'totalIopsSec': ?totalIopsSec,
      'totalIopsSecMax': ?totalIopsSecMax,
      'totalIopsSecMaxLength': ?totalIopsSecMaxLength,
      'writeBytesSec': ?writeBytesSec,
      'writeBytesSecMax': ?writeBytesSecMax,
      'writeBytesSecMaxLength': ?writeBytesSecMaxLength,
      'writeIopsSec': ?writeIopsSec,
      'writeIopsSecMax': ?writeIopsSecMax,
      'writeIopsSecMaxLength': ?writeIopsSecMaxLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      readBytesSec: pulumi.decodeOptionalInput(
        map['readBytesSec'],
        pulumi.decodeNumber,
      ),
      readBytesSecMax: pulumi.decodeOptionalInput(
        map['readBytesSecMax'],
        pulumi.decodeNumber,
      ),
      readBytesSecMaxLength: pulumi.decodeOptionalInput(
        map['readBytesSecMaxLength'],
        pulumi.decodeNumber,
      ),
      readIopsSec: pulumi.decodeOptionalInput(
        map['readIopsSec'],
        pulumi.decodeNumber,
      ),
      readIopsSecMax: pulumi.decodeOptionalInput(
        map['readIopsSecMax'],
        pulumi.decodeNumber,
      ),
      readIopsSecMaxLength: pulumi.decodeOptionalInput(
        map['readIopsSecMaxLength'],
        pulumi.decodeNumber,
      ),
      sizeIopsSec: pulumi.decodeOptionalInput(
        map['sizeIopsSec'],
        pulumi.decodeNumber,
      ),
      totalBytesSec: pulumi.decodeOptionalInput(
        map['totalBytesSec'],
        pulumi.decodeNumber,
      ),
      totalBytesSecMax: pulumi.decodeOptionalInput(
        map['totalBytesSecMax'],
        pulumi.decodeNumber,
      ),
      totalBytesSecMaxLength: pulumi.decodeOptionalInput(
        map['totalBytesSecMaxLength'],
        pulumi.decodeNumber,
      ),
      totalIopsSec: pulumi.decodeOptionalInput(
        map['totalIopsSec'],
        pulumi.decodeNumber,
      ),
      totalIopsSecMax: pulumi.decodeOptionalInput(
        map['totalIopsSecMax'],
        pulumi.decodeNumber,
      ),
      totalIopsSecMaxLength: pulumi.decodeOptionalInput(
        map['totalIopsSecMaxLength'],
        pulumi.decodeNumber,
      ),
      writeBytesSec: pulumi.decodeOptionalInput(
        map['writeBytesSec'],
        pulumi.decodeNumber,
      ),
      writeBytesSecMax: pulumi.decodeOptionalInput(
        map['writeBytesSecMax'],
        pulumi.decodeNumber,
      ),
      writeBytesSecMaxLength: pulumi.decodeOptionalInput(
        map['writeBytesSecMaxLength'],
        pulumi.decodeNumber,
      ),
      writeIopsSec: pulumi.decodeOptionalInput(
        map['writeIopsSec'],
        pulumi.decodeNumber,
      ),
      writeIopsSecMax: pulumi.decodeOptionalInput(
        map['writeIopsSecMax'],
        pulumi.decodeNumber,
      ),
      writeIopsSecMaxLength: pulumi.decodeOptionalInput(
        map['writeIopsSecMaxLength'],
        pulumi.decodeNumber,
      ),
    );
  }
}
