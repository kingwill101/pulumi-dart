// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueryScriptOptions({
  /// Determines which statement in the script represents the "key result",
  /// used to populate the schema and query results of the script job.
  /// Possible values are: `LAST`, `FIRST_SELECT`.
  final pulumi.Input<String?>? keyResultStatement,

  /// Limit on the number of bytes billed per statement. Exceeding this budget results in an error.
  final pulumi.Input<String?>? statementByteBudget,

  /// Timeout period for each statement in a script.
  final pulumi.Input<String?>? statementTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyResultStatement': ?keyResultStatement,
      'statementByteBudget': ?statementByteBudget,
      'statementTimeoutMs': ?statementTimeoutMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyResultStatement: pulumi.decodeOptionalInput(
        map['keyResultStatement'],
        pulumi.decodeString,
      ),
      statementByteBudget: pulumi.decodeOptionalInput(
        map['statementByteBudget'],
        pulumi.decodeString,
      ),
      statementTimeoutMs: pulumi.decodeOptionalInput(
        map['statementTimeoutMs'],
        pulumi.decodeString,
      ),
    );
  }
}
