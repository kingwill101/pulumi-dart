// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SleepAction describes a "sleep" action.
class const SleepActionPatch({
  /// Seconds is the number of seconds to sleep.
  final pulumi.Input<int?>? seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'seconds': ?seconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      seconds: pulumi.decodeOptionalInput(map['seconds'], pulumi.decodeInt),
    );
  }
}
