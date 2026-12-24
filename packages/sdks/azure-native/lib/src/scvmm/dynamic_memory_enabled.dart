import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets a value indicating whether to enable dynamic memory or not.
enum DynamicMemoryEnabled(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("false"),
  valueTrue("true");

  static DynamicMemoryEnabled fromValue(String value) => switch (value) {
    "false" => .valueFalse,
    "true" => .valueTrue,
    _ => throw ArgumentError('Unknown DynamicMemoryEnabled value: $value'),
  };
}
