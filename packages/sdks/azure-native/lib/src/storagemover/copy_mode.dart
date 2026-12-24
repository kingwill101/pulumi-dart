import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy to use for copy.
enum CopyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  additive("Additive"),
  mirror("Mirror");

  static CopyMode fromValue(String value) => switch (value) {
    "Additive" => .additive,
    "Mirror" => .mirror,
    _ => throw ArgumentError('Unknown CopyMode value: $value'),
  };
}
