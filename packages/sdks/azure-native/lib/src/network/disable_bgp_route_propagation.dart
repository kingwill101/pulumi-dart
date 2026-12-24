import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether BGP route propagation is enabled. Defaults to true.
enum DisableBgpRoutePropagation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("False"),
  valueTrue("True");

  static DisableBgpRoutePropagation fromValue(String value) => switch (value) {
    "False" => .valueFalse,
    "True" => .valueTrue,
    _ => throw ArgumentError(
      'Unknown DisableBgpRoutePropagation value: $value',
    ),
  };
}
