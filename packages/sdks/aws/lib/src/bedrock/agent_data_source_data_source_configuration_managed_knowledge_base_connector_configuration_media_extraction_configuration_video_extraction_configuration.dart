// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationVideoExtractionConfiguration({
  /// Whether video extraction is enabled. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> videoExtractionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'videoExtractionStatus': videoExtractionStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      videoExtractionStatus: pulumi.decodeInput(
        map['videoExtractionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
