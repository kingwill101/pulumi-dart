import 'package:pulumi/pulumi.dart' as pulumi;

/// Data type to show in view.
enum PivotTypeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDimension("Dimension"),
  valueTagKey("TagKey");

  static PivotTypeType fromValue(String value) => switch (value) {
    "Dimension" => .valueDimension,
    "TagKey" => .valueTagKey,
    _ => throw ArgumentError('Unknown PivotTypeType value: $value'),
  };
}
