import 'package:pulumi/pulumi.dart' as pulumi;

/// Format or origin of the knowledge source.
enum KnowledgeSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemaOrgMarkup("SchemaOrgMarkup"),
  rssFeeds("RssFeeds"),
  sitemap("Sitemap");

  static KnowledgeSourceType fromValue(String value) => switch (value) {
    "SchemaOrgMarkup" => .schemaOrgMarkup,
    "RssFeeds" => .rssFeeds,
    "Sitemap" => .sitemap,
    _ => throw ArgumentError('Unknown KnowledgeSourceType value: $value'),
  };
}
