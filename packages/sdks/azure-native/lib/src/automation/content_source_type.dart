import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the content source type.
enum ContentSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  embeddedContent("embeddedContent"),
  uri("uri");

  static ContentSourceType fromValue(String value) => switch (value) {
    "embeddedContent" => .embeddedContent,
    "uri" => .uri,
    _ => throw ArgumentError('Unknown ContentSourceType value: $value'),
  };
}
