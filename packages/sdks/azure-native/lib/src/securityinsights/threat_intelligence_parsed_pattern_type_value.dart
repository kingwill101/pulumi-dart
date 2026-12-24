// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes threat kill chain phase entity
class const ThreatIntelligenceParsedPatternTypeValue({
  /// Value of parsed pattern
  final pulumi.Input<String?>? value,

  /// Type of the value
  final pulumi.Input<String?>? valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value, 'valueType': ?valueType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueType: pulumi.decodeOptionalInput(
        map['valueType'],
        pulumi.decodeString,
      ),
    );
  }
}
