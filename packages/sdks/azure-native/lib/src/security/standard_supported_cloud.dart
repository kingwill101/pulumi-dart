import 'package:pulumi/pulumi.dart' as pulumi;

/// The cloud that the standard is supported on.
enum StandardSupportedCloud(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azure("Azure"),
  aWS("AWS"),
  gCP("GCP");

  static StandardSupportedCloud fromValue(String value) => switch (value) {
    "Azure" => .azure,
    "AWS" => .aWS,
    "GCP" => .gCP,
    _ => throw ArgumentError('Unknown StandardSupportedCloud value: $value'),
  };
}
