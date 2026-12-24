// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The KPI alias.
class const KpiAliasResponse({
  /// KPI alias name.
  required final pulumi.Input<String> aliasName,

  /// The expression.
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aliasName': aliasName, 'expression': expression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasName: pulumi.decodeInput(map['aliasName'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
