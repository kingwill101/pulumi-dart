import 'package:pulumi/pulumi.dart' as pulumi;

/// Has type of the column to group.
enum QueryColumnType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTagKey("TagKey"),
  valueDimension("Dimension");

  static QueryColumnType fromValue(String value) => switch (value) {
    "TagKey" => .valueTagKey,
    "Dimension" => .valueDimension,
    _ => throw ArgumentError('Unknown QueryColumnType value: $value'),
  };
}
