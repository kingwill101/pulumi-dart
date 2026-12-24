import 'package:pulumi/pulumi.dart' as pulumi;

/// Backend address synchronous mode for the backend pool
enum SyncMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("Automatic"),
  valueManual("Manual");

  static SyncMode fromValue(String value) => switch (value) {
    "Automatic" => .valueAutomatic,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown SyncMode value: $value'),
  };
}
