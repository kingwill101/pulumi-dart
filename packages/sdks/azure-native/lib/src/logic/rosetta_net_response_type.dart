import 'package:pulumi/pulumi.dart' as pulumi;

/// The value indicating whether the RosettaNet PIP communication is synchronous.
enum RosettaNetResponseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSync("Sync"),
  valueAsync("Async");

  static RosettaNetResponseType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Sync" => .valueSync,
    "Async" => .valueAsync,
    _ => throw ArgumentError('Unknown RosettaNetResponseType value: $value'),
  };
}
