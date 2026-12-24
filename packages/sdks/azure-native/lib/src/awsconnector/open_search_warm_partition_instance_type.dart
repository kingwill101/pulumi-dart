import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum OpenSearchWarmPartitionInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ultrawarm1LargeSearch("ultrawarm1.large.search"),
  ultrawarm1MediumSearch("ultrawarm1.medium.search"),
  ultrawarm1XlargeSearch("ultrawarm1.xlarge.search");

  static OpenSearchWarmPartitionInstanceType fromValue(String value) =>
      switch (value) {
        "ultrawarm1.large.search" => .ultrawarm1LargeSearch,
        "ultrawarm1.medium.search" => .ultrawarm1MediumSearch,
        "ultrawarm1.xlarge.search" => .ultrawarm1XlargeSearch,
        _ => throw ArgumentError(
          'Unknown OpenSearchWarmPartitionInstanceType value: $value',
        ),
      };
}
