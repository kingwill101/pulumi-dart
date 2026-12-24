// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SleepAction describes a "sleep" action.
class const SleepAction({
  /// Seconds is the number of seconds to sleep.
  required final pulumi.Input<int> seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'seconds': seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(seconds: pulumi.decodeInput(map['seconds'], pulumi.decodeInt));
  }
}
