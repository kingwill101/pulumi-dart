// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineSinkConfigRollingPolicy({
  /// Files will be rolled after reaching this number of bytes
  final pulumi.Input<int?>? fileSizeBytes,

  /// Number of seconds of inactivity to wait before rolling over to a new file
  final pulumi.Input<int?>? inactivitySeconds,

  /// Number of seconds to wait before rolling over to a new file
  final pulumi.Input<int?>? intervalSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSizeBytes': ?fileSizeBytes,
      'inactivitySeconds': ?inactivitySeconds,
      'intervalSeconds': ?intervalSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSizeBytes: pulumi.decodeOptionalInput(
        map['fileSizeBytes'],
        pulumi.decodeInt,
      ),
      inactivitySeconds: pulumi.decodeOptionalInput(
        map['inactivitySeconds'],
        pulumi.decodeInt,
      ),
      intervalSeconds: pulumi.decodeOptionalInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
