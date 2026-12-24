import 'package:pulumi/pulumi.dart' as pulumi;

/// The frontdoor request mode.
enum FrontdoorRequestMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  useManifest("UseManifest");

  static FrontdoorRequestMode fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "UseManifest" => .useManifest,
    _ => throw ArgumentError('Unknown FrontdoorRequestMode value: $value'),
  };
}
