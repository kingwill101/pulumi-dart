import 'package:pulumi/pulumi.dart' as pulumi;

/// The cloud that the standard is supported on.
enum StandardSupportedClouds(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aWS("AWS"),
  gCP("GCP");

  static StandardSupportedClouds fromValue(String value) => switch (value) {
    "AWS" => .aWS,
    "GCP" => .gCP,
    _ => throw ArgumentError('Unknown StandardSupportedClouds value: $value'),
  };
}
