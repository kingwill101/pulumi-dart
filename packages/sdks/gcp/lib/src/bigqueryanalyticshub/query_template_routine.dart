// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueryTemplateRoutine({
  /// SQL query logic.
  final pulumi.Input<String?>? definitionBody,

  /// Type of routine (e.g., TABLE_VALUED_FUNCTION).
  /// Possible values are: `TABLE_VALUED_FUNCTION`.
  final pulumi.Input<String?>? routineType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitionBody': ?definitionBody,
      'routineType': ?routineType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitionBody: pulumi.decodeOptionalInput(
        map['definitionBody'],
        pulumi.decodeString,
      ),
      routineType: pulumi.decodeOptionalInput(
        map['routineType'],
        pulumi.decodeString,
      ),
    );
  }
}
