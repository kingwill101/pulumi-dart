import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed application definition artifact type.
enum ApplicationArtifactType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueTemplate("Template"),
  valueCustom("Custom");

  static ApplicationArtifactType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Template" => .valueTemplate,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown ApplicationArtifactType value: $value'),
  };
}
