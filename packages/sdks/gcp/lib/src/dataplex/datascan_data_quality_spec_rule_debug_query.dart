// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataQualitySpecRuleDebugQuery({
  /// Specifies the description of the debug query.
  /// The maximum length is 1,024 characters.
  final pulumi.Input<String?>? description,

  /// Specifies the SQL statement to be executed.
  required final pulumi.Input<String> sqlStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'sqlStatement': sqlStatement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      sqlStatement: pulumi.decodeInput(
        map['sqlStatement'],
        pulumi.decodeString,
      ),
    );
  }
}
