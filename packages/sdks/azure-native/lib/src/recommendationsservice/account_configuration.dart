import 'package:pulumi/pulumi.dart' as pulumi;

/// Account configuration. This can only be set at RecommendationsService Account creation.
enum AccountConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueCapacity("Capacity");

  static AccountConfiguration fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Capacity" => .valueCapacity,
    _ => throw ArgumentError('Unknown AccountConfiguration value: $value'),
  };
}
