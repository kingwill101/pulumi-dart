import 'package:pulumi/pulumi.dart' as pulumi;

/// Sticky Session Affinity
enum Affinity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSticky("sticky"),
  valueNone("none");

  static Affinity fromValue(String value) => switch (value) {
    "sticky" => .valueSticky,
    "none" => .valueNone,
    _ => throw ArgumentError('Unknown Affinity value: $value'),
  };
}
