import 'package:pulumi/pulumi.dart' as pulumi;

/// Has type of the column to group.
enum ReportColumnType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTag("Tag"),
  valueDimension("Dimension");

  static ReportColumnType fromValue(String value) => switch (value) {
    "Tag" => .valueTag,
    "Dimension" => .valueDimension,
    _ => throw ArgumentError('Unknown ReportColumnType value: $value'),
  };
}
