import 'package:pulumi/pulumi.dart' as pulumi;

/// The retrieval importance of the property during search.
enum GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  retrievalImportanceUnspecified("RETRIEVAL_IMPORTANCE_UNSPECIFIED"),
  highest("HIGHEST"),
  higher("HIGHER"),
  high("HIGH"),
  medium("MEDIUM"),
  low("LOW"),
  lowest("LOWEST");

  static GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance
  fromValue(String value) => switch (value) {
    "RETRIEVAL_IMPORTANCE_UNSPECIFIED" => .retrievalImportanceUnspecified,
    "HIGHEST" => .highest,
    "HIGHER" => .higher,
    "HIGH" => .high,
    "MEDIUM" => .medium,
    "LOW" => .low,
    "LOWEST" => .lowest,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContentwarehouseV1PropertyDefinitionRetrievalImportance value: $value',
    ),
  };
}
