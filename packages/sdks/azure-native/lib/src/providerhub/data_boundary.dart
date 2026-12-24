import 'package:pulumi/pulumi.dart' as pulumi;

/// The data boundary.
enum DataBoundary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notDefined("NotDefined"),
  global("Global"),
  eU("EU"),
  uS("US");

  static DataBoundary fromValue(String value) => switch (value) {
    "NotDefined" => .notDefined,
    "Global" => .global,
    "EU" => .eU,
    "US" => .uS,
    _ => throw ArgumentError('Unknown DataBoundary value: $value'),
  };
}
