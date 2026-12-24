// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainThrottleGroupsThrottleGroup({
  /// Specifies the name for a throttle group configuration.
  final pulumi.Input<String?>? groupName,

  /// Configures the read bytes per second limit for the throttle group.
  final pulumi.Input<double?>? readBytesSec,

  /// Sets the maximum read bytes per second limit for the throttle group.
  final pulumi.Input<double?>? readBytesSecMax,

  /// Configures the maximum read bytes per second limit length for the throttle group.
  final pulumi.Input<double?>? readBytesSecMaxLength,

  /// Sets the read IOPS limit for the throttle group.
  final pulumi.Input<double?>? readIopsSec,

  /// Configures the maximum read IOPS limit for the throttle group.
  final pulumi.Input<double?>? readIopsSecMax,

  /// Sets the maximum read IOPS limit length for the throttle group.
  final pulumi.Input<double?>? readIopsSecMaxLength,

  /// Configures the size IOPS limit for the throttle group.
  final pulumi.Input<double?>? sizeIopsSec,

  /// Sets the total bytes per second limit for the throttle group.
  final pulumi.Input<double?>? totalBytesSec,

  /// Configures the maximum total bytes per second limit for the throttle group.
  final pulumi.Input<double?>? totalBytesSecMax,

  /// Configures the maximum number of bytes per second for the throttle group, defining a limit for data transfer over time.
  final pulumi.Input<double?>? totalBytesSecMaxLength,

  /// Sets the total number of input/output operations per second allowed for the throttle group, controlling the disk performance.
  final pulumi.Input<double?>? totalIopsSec,

  /// Specifies the maximum limit for input/output operations per second for the throttle group, capping potential performance.
  final pulumi.Input<double?>? totalIopsSecMax,

  /// Defines the maximum length of input/output operations per second for the throttle group, determining how much of this limit can be used.
  final pulumi.Input<double?>? totalIopsSecMaxLength,

  /// Configures the number of bytes per second that can be written by the throttle group, limiting write operations.
  final pulumi.Input<double?>? writeBytesSec,

  /// Sets the maximum number of bytes per second that can be written, imposing a cap on write throughput for the throttle group.
  final pulumi.Input<double?>? writeBytesSecMax,

  /// Specifies the maximum length of write operations measured in bytes per second for the throttle group.
  final pulumi.Input<double?>? writeBytesSecMaxLength,

  /// Configures the total number of write input/output operations per second that the throttle group can perform.
  final pulumi.Input<double?>? writeIopsSec,

  /// Sets the maximum limit for write input/output operations per second for the throttle group, restricting performance.
  final pulumi.Input<double?>? writeIopsSecMax,

  /// Defines the maximum length of write input/output operations per second for the throttle group, indicating the extent of its limits.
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
