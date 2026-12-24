import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The category of the attribute. The value of this field cannot be changed after creation.
enum AttributeDefinitionCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  categoryUnspecified("CATEGORY_UNSPECIFIED"),
  resource("RESOURCE"),
  request("REQUEST");

  static AttributeDefinitionCategory fromValue(String value) => switch (value) {
    "CATEGORY_UNSPECIFIED" => .categoryUnspecified,
    "RESOURCE" => .resource,
    "REQUEST" => .request,
    _ => throw ArgumentError(
      'Unknown AttributeDefinitionCategory value: $value',
    ),
  };
}
