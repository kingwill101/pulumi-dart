import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of resources contained in this cost allocation rule
enum CostAllocationResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dimension("Dimension"),
  tag("Tag");

  static CostAllocationResourceType fromValue(String value) => switch (value) {
    "Dimension" => .dimension,
    "Tag" => .tag,
    _ => throw ArgumentError(
      'Unknown CostAllocationResourceType value: $value',
    ),
  };
}
