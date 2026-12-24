// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OptInCondition({
  /// Expression written based on the Cedar Policy Language used to match the principal attributes.
  final pulumi.Input<String?>? expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': ?expression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
    );
  }
}
