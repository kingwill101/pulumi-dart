import 'package:pulumi/pulumi.dart' as pulumi;

/// Alert detail
enum AlertDetail(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisplayName("DisplayName"),
  valueSeverity("Severity");

  static AlertDetail fromValue(String value) => switch (value) {
    "DisplayName" => .valueDisplayName,
    "Severity" => .valueSeverity,
    _ => throw ArgumentError('Unknown AlertDetail value: $value'),
  };
}
