// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineSinksResultConfigRollingPolicy({
  /// Files will be rolled after reaching this number of bytes
  required final pulumi.Input<int> fileSizeBytes,

  /// Number of seconds of inactivity to wait before rolling over to a new file
  required final pulumi.Input<int> inactivitySeconds,

  /// Number of seconds to wait before rolling over to a new file
  required final pulumi.Input<int> intervalSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSizeBytes': fileSizeBytes,
      'inactivitySeconds': inactivitySeconds,
      'intervalSeconds': intervalSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSizeBytes: pulumi.decodeInput(map['fileSizeBytes'], pulumi.decodeInt),
      inactivitySeconds: pulumi.decodeInput(
        map['inactivitySeconds'],
        pulumi.decodeInt,
      ),
      intervalSeconds: pulumi.decodeInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
