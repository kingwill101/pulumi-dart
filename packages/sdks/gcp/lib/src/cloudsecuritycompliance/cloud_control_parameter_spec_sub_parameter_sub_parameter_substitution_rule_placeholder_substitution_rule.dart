// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudControlParameterSpecSubParameterSubParameterSubstitutionRulePlaceholderSubstitutionRule({
  /// Fully qualified proto attribute path (e.g., dot notation)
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
