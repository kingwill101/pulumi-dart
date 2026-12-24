// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The KPI extract.
class const KpiExtractResponse({
  /// The expression.
  required final pulumi.Input<String> expression,

  /// KPI extract name.
  required final pulumi.Input<String> extractName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': expression,
      'extractName': extractName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      extractName: pulumi.decodeInput(map['extractName'], pulumi.decodeString),
    );
  }
}
