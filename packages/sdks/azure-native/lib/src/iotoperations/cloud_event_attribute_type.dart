import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud event mapping config.
enum CloudEventAttributeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  propagate("Propagate"),
  createOrRemap("CreateOrRemap");

  static CloudEventAttributeType fromValue(String value) => switch (value) {
    "Propagate" => .propagate,
    "CreateOrRemap" => .createOrRemap,
    _ => throw ArgumentError('Unknown CloudEventAttributeType value: $value'),
  };
}
