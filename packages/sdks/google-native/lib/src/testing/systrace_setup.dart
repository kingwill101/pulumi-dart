// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystraceSetup({
  /// Systrace duration in seconds. Should be between 1 and 30 seconds. 0 disables systrace.
  final pulumi.Input<int?>? durationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'durationSeconds': ?durationSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
