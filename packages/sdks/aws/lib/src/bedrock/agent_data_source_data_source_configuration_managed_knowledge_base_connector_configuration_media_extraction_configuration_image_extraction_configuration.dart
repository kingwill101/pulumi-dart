// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationImageExtractionConfiguration({
  /// Whether image extraction is enabled. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> imageExtractionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'imageExtractionStatus': imageExtractionStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageExtractionStatus: pulumi.decodeInput(
        map['imageExtractionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
