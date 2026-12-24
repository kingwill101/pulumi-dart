// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAutomatedBackupPolicyTimeBasedRetention({
  /// The retention period.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  required final pulumi.Input<String> retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retentionPeriod': retentionPeriod};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPeriod: pulumi.decodeInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
