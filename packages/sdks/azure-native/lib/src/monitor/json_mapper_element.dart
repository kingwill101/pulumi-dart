import 'package:pulumi/pulumi.dart' as pulumi;

/// Define the destination's element. The element is the body or the attributes of the message, to which the json array mapper will write the output map.
enum JsonMapperElement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  body("body"),
  attributes("attributes");

  static JsonMapperElement fromValue(String value) => switch (value) {
    "body" => .body,
    "attributes" => .attributes,
    _ => throw ArgumentError('Unknown JsonMapperElement value: $value'),
  };
}
