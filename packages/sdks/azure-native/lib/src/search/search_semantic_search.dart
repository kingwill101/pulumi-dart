import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the availability and billing plan for semantic search on the Azure AI Search service. This configuration is only available for certain pricing tiers in certain regions.
enum SearchSemanticSearch(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  free("free"),
  standard("standard");

  static SearchSemanticSearch fromValue(String value) => switch (value) {
    "disabled" => .disabled,
    "free" => .free,
    "standard" => .standard,
    _ => throw ArgumentError('Unknown SearchSemanticSearch value: $value'),
  };
}
