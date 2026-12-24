import 'package:pulumi/pulumi.dart' as pulumi;

/// the packageKind of the package contains this template
enum PackageKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSolution("Solution"),
  valueStandalone("Standalone");

  static PackageKind fromValue(String value) => switch (value) {
    "Solution" => .valueSolution,
    "Standalone" => .valueStandalone,
    _ => throw ArgumentError('Unknown PackageKind value: $value'),
  };
}
