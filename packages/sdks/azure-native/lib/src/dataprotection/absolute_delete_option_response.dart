// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Delete option with duration
class const AbsoluteDeleteOptionResponse({
  /// Duration of deletion after given timespan
  required final pulumi.Input<String> duration,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'AbsoluteDeleteOption'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': duration, 'objectType': objectType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
