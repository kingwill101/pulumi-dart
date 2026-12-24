import 'package:pulumi/pulumi.dart' as pulumi;

/// The scanning mode for the VM scan.
enum ScanningMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default");

  static ScanningMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    _ => throw ArgumentError('Unknown ScanningMode value: $value'),
  };
}
