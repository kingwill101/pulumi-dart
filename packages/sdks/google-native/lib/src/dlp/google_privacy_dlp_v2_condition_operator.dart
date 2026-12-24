import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Operator used to compare the field or infoType to the value.
enum GooglePrivacyDlpV2ConditionOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  relationalOperatorUnspecified("RELATIONAL_OPERATOR_UNSPECIFIED"),
  equalTo("EQUAL_TO"),
  notEqualTo("NOT_EQUAL_TO"),
  greaterThan("GREATER_THAN"),
  lessThan("LESS_THAN"),
  greaterThanOrEquals("GREATER_THAN_OR_EQUALS"),
  lessThanOrEquals("LESS_THAN_OR_EQUALS"),
  exists("EXISTS");

  static GooglePrivacyDlpV2ConditionOperator fromValue(String value) =>
      switch (value) {
        "RELATIONAL_OPERATOR_UNSPECIFIED" => .relationalOperatorUnspecified,
        "EQUAL_TO" => .equalTo,
        "NOT_EQUAL_TO" => .notEqualTo,
        "GREATER_THAN" => .greaterThan,
        "LESS_THAN" => .lessThan,
        "GREATER_THAN_OR_EQUALS" => .greaterThanOrEquals,
        "LESS_THAN_OR_EQUALS" => .lessThanOrEquals,
        "EXISTS" => .exists,
        _ => throw ArgumentError(
          'Unknown GooglePrivacyDlpV2ConditionOperator value: $value',
        ),
      };
}
