import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource Origin.
enum ResourceOrigin(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azure("Azure"),
  aWS("AWS"),
  gCP("GCP");

  static ResourceOrigin fromValue(String value) => switch (value) {
    "Azure" => .azure,
    "AWS" => .aWS,
    "GCP" => .gCP,
    _ => throw ArgumentError('Unknown ResourceOrigin value: $value'),
  };
}
