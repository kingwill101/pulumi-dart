import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to indicate type of Continuous backup mode
enum ContinuousTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueContinuous7Days("Continuous7Days"),
  valueContinuous30Days("Continuous30Days");

  static ContinuousTier fromValue(String value) => switch (value) {
    "Continuous7Days" => .valueContinuous7Days,
    "Continuous30Days" => .valueContinuous30Days,
    _ => throw ArgumentError('Unknown ContinuousTier value: $value'),
  };
}
