// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The time for a scaling action to occur.
class const TimeResponse({
  /// The hour.
  required final pulumi.Input<int> hour,

  /// The minute.
  required final pulumi.Input<int> minute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hour': hour, 'minute': minute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hour: pulumi.decodeInput(map['hour'], pulumi.decodeInt),
      minute: pulumi.decodeInput(map['minute'], pulumi.decodeInt),
    );
  }
}
