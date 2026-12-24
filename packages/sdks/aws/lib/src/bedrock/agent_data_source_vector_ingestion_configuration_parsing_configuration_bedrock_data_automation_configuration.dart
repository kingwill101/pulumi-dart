import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationParsingConfigurationBedrockDataAutomationConfiguration({
  /// Whether to enable parsing of multimodal data, including both text and images. Valid value: `MULTIMODAL`.
  final pulumi.Input<String?>? parsingModality,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parsingModality': ?parsingModality};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parsingModality: pulumi.decodeOptionalInput(
        map['parsingModality'],
        pulumi.decodeString,
      ),
    );
  }
}
