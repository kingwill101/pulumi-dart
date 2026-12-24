// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationAudioExtractionConfiguration({
  /// Whether audio extraction is enabled. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> audioExtractionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audioExtractionStatus': audioExtractionStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioExtractionStatus: pulumi.decodeInput(
        map['audioExtractionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
