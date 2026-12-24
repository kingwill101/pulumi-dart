import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The update method to use with this Index. If not set, BATCH_UPDATE will be used by default.
enum IndexIndexUpdateMethodAiplatformV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  indexUpdateMethodUnspecified("INDEX_UPDATE_METHOD_UNSPECIFIED"),
  batchUpdate("BATCH_UPDATE"),
  streamUpdate("STREAM_UPDATE");

  static IndexIndexUpdateMethodAiplatformV1beta1 fromValue(String value) =>
      switch (value) {
        "INDEX_UPDATE_METHOD_UNSPECIFIED" => .indexUpdateMethodUnspecified,
        "BATCH_UPDATE" => .batchUpdate,
        "STREAM_UPDATE" => .streamUpdate,
        _ => throw ArgumentError(
          'Unknown IndexIndexUpdateMethodAiplatformV1beta1 value: $value',
        ),
      };
}
