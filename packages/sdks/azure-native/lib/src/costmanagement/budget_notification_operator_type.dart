import 'package:pulumi/pulumi.dart' as pulumi;

/// The comparison operator.
///
/// Supported for CategoryType(s): Cost, ReservationUtilization.
///
/// Supported operators for **CategoryType: Cost**
/// - GreaterThan
/// - GreaterThanOrEqualTo
///
/// Supported operators for **CategoryType: ReservationUtilization**
/// - LessThan
enum BudgetNotificationOperatorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equalTo("EqualTo"),
  greaterThan("GreaterThan"),
  greaterThanOrEqualTo("GreaterThanOrEqualTo"),
  lessThan("LessThan");

  static BudgetNotificationOperatorType fromValue(String value) =>
      switch (value) {
        "EqualTo" => .equalTo,
        "GreaterThan" => .greaterThan,
        "GreaterThanOrEqualTo" => .greaterThanOrEqualTo,
        "LessThan" => .lessThan,
        _ => throw ArgumentError(
          'Unknown BudgetNotificationOperatorType value: $value',
        ),
      };
}
