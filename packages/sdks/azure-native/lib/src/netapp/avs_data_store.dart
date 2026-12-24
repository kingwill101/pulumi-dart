import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the volume is enabled for Azure VMware Solution (AVS) datastore purpose
enum AvsDataStore(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AvsDataStore fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AvsDataStore value: $value'),
  };
}
