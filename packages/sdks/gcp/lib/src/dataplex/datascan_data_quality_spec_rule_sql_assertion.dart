// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecRuleSqlAssertion({
  /// The SQL statement.
  required final pulumi.Input<String> sqlStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sqlStatement': sqlStatement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sqlStatement: pulumi.decodeInput(
        map['sqlStatement'],
        pulumi.decodeString,
      ),
    );
  }
}
