import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the dataset.
enum GoogleCloudDatacatalogV1VertexDatasetSpecDataType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataTypeUnspecified("DATA_TYPE_UNSPECIFIED"),
  table("TABLE"),
  image("IMAGE"),
  text("TEXT"),
  video("VIDEO"),
  conversation("CONVERSATION"),
  timeSeries("TIME_SERIES"),
  document("DOCUMENT"),
  textToSpeech("TEXT_TO_SPEECH"),
  translation("TRANSLATION"),
  storeVision("STORE_VISION"),
  enterpriseKnowledgeGraph("ENTERPRISE_KNOWLEDGE_GRAPH"),
  textPrompt("TEXT_PROMPT");

  static GoogleCloudDatacatalogV1VertexDatasetSpecDataType fromValue(
    String value,
  ) => switch (value) {
    "DATA_TYPE_UNSPECIFIED" => .dataTypeUnspecified,
    "TABLE" => .table,
    "IMAGE" => .image,
    "TEXT" => .text,
    "VIDEO" => .video,
    "CONVERSATION" => .conversation,
    "TIME_SERIES" => .timeSeries,
    "DOCUMENT" => .document,
    "TEXT_TO_SPEECH" => .textToSpeech,
    "TRANSLATION" => .translation,
    "STORE_VISION" => .storeVision,
    "ENTERPRISE_KNOWLEDGE_GRAPH" => .enterpriseKnowledgeGraph,
    "TEXT_PROMPT" => .textPrompt,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1VertexDatasetSpecDataType value: $value',
    ),
  };
}
