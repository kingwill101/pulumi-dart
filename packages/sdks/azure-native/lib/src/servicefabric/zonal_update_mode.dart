import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the update mode for Cross Az clusters.
enum ZonalUpdateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueFast("Fast");

  static ZonalUpdateMode fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Fast" => .valueFast,
    _ => throw ArgumentError('Unknown ZonalUpdateMode value: $value'),
  };
}
