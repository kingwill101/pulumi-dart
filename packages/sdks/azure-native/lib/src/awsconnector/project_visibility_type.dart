import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ProjectVisibilityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pRIVATE("PRIVATE"),
  pUBLICREAD("PUBLIC_READ");

  static ProjectVisibilityType fromValue(String value) => switch (value) {
    "PRIVATE" => .pRIVATE,
    "PUBLIC_READ" => .pUBLICREAD,
    _ => throw ArgumentError('Unknown ProjectVisibilityType value: $value'),
  };
}
