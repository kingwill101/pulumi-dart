import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SummaryStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  impaired("impaired"),
  initializing("initializing"),
  insufficientData("insufficient-data"),
  notApplicable("not-applicable"),
  ok("ok");

  static SummaryStatus fromValue(String value) => switch (value) {
    "impaired" => .impaired,
    "initializing" => .initializing,
    "insufficient-data" => .insufficientData,
    "not-applicable" => .notApplicable,
    "ok" => .ok,
    _ => throw ArgumentError('Unknown SummaryStatus value: $value'),
  };
}
