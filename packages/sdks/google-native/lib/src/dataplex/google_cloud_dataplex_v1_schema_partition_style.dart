import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The structure of paths containing partition data within the entity.
enum GoogleCloudDataplexV1SchemaPartitionStyle(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  partitionStyleUnspecified("PARTITION_STYLE_UNSPECIFIED"),
  hiveCompatible("HIVE_COMPATIBLE");

  static GoogleCloudDataplexV1SchemaPartitionStyle fromValue(String value) =>
      switch (value) {
        "PARTITION_STYLE_UNSPECIFIED" => .partitionStyleUnspecified,
        "HIVE_COMPATIBLE" => .hiveCompatible,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1SchemaPartitionStyle value: $value',
        ),
      };
}
