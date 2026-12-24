import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto-tracking configuration.
enum AutoTrackingConfiguration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("disabled"),
  valueXBand("xBand"),
  valueSBand("sBand");

  static AutoTrackingConfiguration fromValue(String value) => switch (value) {
    "disabled" => .valueDisabled,
    "xBand" => .valueXBand,
    "sBand" => .valueSBand,
    _ => throw ArgumentError('Unknown AutoTrackingConfiguration value: $value'),
  };
}
