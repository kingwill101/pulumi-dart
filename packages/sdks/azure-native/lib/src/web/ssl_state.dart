import 'package:pulumi/pulumi.dart' as pulumi;

/// SSL type.
enum SslState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueSniEnabled("SniEnabled"),
  valueIpBasedEnabled("IpBasedEnabled");

  static SslState fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "SniEnabled" => .valueSniEnabled,
    "IpBasedEnabled" => .valueIpBasedEnabled,
    _ => throw ArgumentError('Unknown SslState value: $value'),
  };
}
