// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CloudControlParameterSpecSubParameterSubParameterValidationRegexpPattern({
  /// Regex Pattern to match the value(s) of parameter.
  required final pulumi.Input<String> pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pattern': pattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
    );
  }
}
