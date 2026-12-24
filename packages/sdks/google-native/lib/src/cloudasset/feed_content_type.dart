import 'package:pulumi/pulumi.dart' as pulumi;

/// Asset content type. If not specified, no content but the asset name and type will be returned.
enum FeedContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contentTypeUnspecified("CONTENT_TYPE_UNSPECIFIED"),
  resource("RESOURCE"),
  iamPolicy("IAM_POLICY"),
  orgPolicy("ORG_POLICY"),
  accessPolicy("ACCESS_POLICY"),
  osInventory("OS_INVENTORY"),
  relationship("RELATIONSHIP");

  static FeedContentType fromValue(String value) => switch (value) {
    "CONTENT_TYPE_UNSPECIFIED" => .contentTypeUnspecified,
    "RESOURCE" => .resource,
    "IAM_POLICY" => .iamPolicy,
    "ORG_POLICY" => .orgPolicy,
    "ACCESS_POLICY" => .accessPolicy,
    "OS_INVENTORY" => .osInventory,
    "RELATIONSHIP" => .relationship,
    _ => throw ArgumentError('Unknown FeedContentType value: $value'),
  };
}
