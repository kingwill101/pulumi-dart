import 'package:pulumi/pulumi.dart' as pulumi;

/// Enabled DNS proxy type, disabled by default
enum EnabledDNSType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCUSTOM("CUSTOM"),
  valueAZURE("AZURE");

  static EnabledDNSType fromValue(String value) => switch (value) {
    "CUSTOM" => .valueCUSTOM,
    "AZURE" => .valueAZURE,
    _ => throw ArgumentError('Unknown EnabledDNSType value: $value'),
  };
}
