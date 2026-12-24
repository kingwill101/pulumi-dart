// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudControlParameterSpecSubParameterSubParameterSubstitutionRuleAttributeSubstitutionRule({
  /// Fully qualified proto attribute path (in dot notation).
  /// Example: rules[0].cel_expression.resource_types_values
  final pulumi.Input<String?>? attribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attribute': ?attribute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeOptionalInput(
        map['attribute'],
        pulumi.decodeString,
      ),
    );
  }
}
