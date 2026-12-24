// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model that represents a delay action.
class const DelayActionResponse({
  /// ISO8601 formatted string that represents a duration.
  required final pulumi.Input<String> duration,

  /// String that represents a Capability URN.
  required final pulumi.Input<String> name,

  /// Enum that discriminates between action models.
  /// Expected value is 'delay'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': duration, 'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
