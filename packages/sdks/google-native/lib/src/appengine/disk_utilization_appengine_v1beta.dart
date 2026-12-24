// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target scaling by disk usage. Only applicable in the App Engine flexible environment.
class const DiskUtilizationAppengineV1beta({
  /// Target bytes read per second.
  final pulumi.Input<int?>? targetReadBytesPerSecond,

  /// Target ops read per seconds.
  final pulumi.Input<int?>? targetReadOpsPerSecond,

  /// Target bytes written per second.
  final pulumi.Input<int?>? targetWriteBytesPerSecond,

  /// Target ops written per second.
  final pulumi.Input<int?>? targetWriteOpsPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetReadBytesPerSecond': ?targetReadBytesPerSecond,
      'targetReadOpsPerSecond': ?targetReadOpsPerSecond,
      'targetWriteBytesPerSecond': ?targetWriteBytesPerSecond,
      'targetWriteOpsPerSecond': ?targetWriteOpsPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetReadBytesPerSecond: pulumi.decodeOptionalInput(
        map['targetReadBytesPerSecond'],
        pulumi.decodeInt,
      ),
      targetReadOpsPerSecond: pulumi.decodeOptionalInput(
        map['targetReadOpsPerSecond'],
        pulumi.decodeInt,
      ),
      targetWriteBytesPerSecond: pulumi.decodeOptionalInput(
        map['targetWriteBytesPerSecond'],
        pulumi.decodeInt,
      ),
      targetWriteOpsPerSecond: pulumi.decodeOptionalInput(
        map['targetWriteOpsPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
