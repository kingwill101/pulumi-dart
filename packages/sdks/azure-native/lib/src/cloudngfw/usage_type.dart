import 'package:pulumi/pulumi.dart' as pulumi;

/// different usage type like PAYG/COMMITTED
enum UsageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePAYG("PAYG"),
  valueCOMMITTED("COMMITTED");

  static UsageType fromValue(String value) => switch (value) {
    "PAYG" => .valuePAYG,
    "COMMITTED" => .valueCOMMITTED,
    _ => throw ArgumentError('Unknown UsageType value: $value'),
  };
}
