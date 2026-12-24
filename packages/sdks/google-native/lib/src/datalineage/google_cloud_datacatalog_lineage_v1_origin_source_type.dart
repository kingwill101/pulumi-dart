import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the source. Use of a source_type other than `CUSTOM` for process creation or updating is highly discouraged, and may be restricted in the future without notice.
enum GoogleCloudDatacatalogLineageV1OriginSourceType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sourceTypeUnspecified("SOURCE_TYPE_UNSPECIFIED"),
  custom("CUSTOM"),
  bigquery("BIGQUERY"),
  dataFusion("DATA_FUSION"),
  composer("COMPOSER"),
  lookerStudio("LOOKER_STUDIO"),
  dataproc("DATAPROC");

  static GoogleCloudDatacatalogLineageV1OriginSourceType fromValue(
    String value,
  ) => switch (value) {
    "SOURCE_TYPE_UNSPECIFIED" => .sourceTypeUnspecified,
    "CUSTOM" => .custom,
    "BIGQUERY" => .bigquery,
    "DATA_FUSION" => .dataFusion,
    "COMPOSER" => .composer,
    "LOOKER_STUDIO" => .lookerStudio,
    "DATAPROC" => .dataproc,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogLineageV1OriginSourceType value: $value',
    ),
  };
}
