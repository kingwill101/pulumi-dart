// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreatIntelligenceIndicatorParsedPatternPatternTypeValue({
  /// The value of the parsed pattern type.
  final pulumi.Input<String?>? value,

  /// The type of the value of the parsed pattern type value.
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
