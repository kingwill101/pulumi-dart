// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystraceSetupResponse({
  /// Systrace duration in seconds. Should be between 1 and 30 seconds. 0 disables systrace.
  required final pulumi.Input<int> durationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'durationSeconds': durationSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationSeconds: pulumi.decodeInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
