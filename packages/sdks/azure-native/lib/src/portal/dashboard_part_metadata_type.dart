import 'package:pulumi/pulumi.dart' as pulumi;

/// The dashboard part metadata type.
enum DashboardPartMetadataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  markdown("Extension/HubsExtension/PartType/MarkdownPart");

  static DashboardPartMetadataType fromValue(String value) => switch (value) {
    "Extension/HubsExtension/PartType/MarkdownPart" => .markdown,
    _ => throw ArgumentError('Unknown DashboardPartMetadataType value: $value'),
  };
}
