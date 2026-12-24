import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies for what type of messages sampling settings should not apply.
enum AlwaysLog(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllErrors("allErrors");

  static AlwaysLog fromValue(String value) => switch (value) {
    "allErrors" => .valueAllErrors,
    _ => throw ArgumentError('Unknown AlwaysLog value: $value'),
  };
}
