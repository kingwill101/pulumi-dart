import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets consolidation type.
enum ConsolidationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  full("Full"),
  asOnSource("AsOnSource");

  static ConsolidationType fromValue(String value) => switch (value) {
    "Full" => .full,
    "AsOnSource" => .asOnSource,
    _ => throw ArgumentError('Unknown ConsolidationType value: $value'),
  };
}
