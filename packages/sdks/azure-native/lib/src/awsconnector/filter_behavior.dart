import 'package:pulumi/pulumi.dart' as pulumi;

/// How to handle logs that satisfy the filter's conditions and requirement.
enum FilterBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dROP("DROP"),
  kEEP("KEEP");

  static FilterBehavior fromValue(String value) => switch (value) {
    "DROP" => .dROP,
    "KEEP" => .kEEP,
    _ => throw ArgumentError('Unknown FilterBehavior value: $value'),
  };
}
