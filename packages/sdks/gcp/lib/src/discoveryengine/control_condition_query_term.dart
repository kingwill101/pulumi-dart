// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlConditionQueryTerm({
  /// If true, the query term must be an exact match. Otherwise, the query term can be a partial match.
  final pulumi.Input<bool?>? fullMatch,

  /// The value of the query term.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fullMatch': ?fullMatch, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullMatch: pulumi.decodeOptionalInput(
        map['fullMatch'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
