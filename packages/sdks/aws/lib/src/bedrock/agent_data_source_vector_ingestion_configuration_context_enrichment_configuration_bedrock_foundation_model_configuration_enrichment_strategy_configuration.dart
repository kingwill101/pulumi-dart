// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfigurationBedrockFoundationModelConfigurationEnrichmentStrategyConfiguration({
  /// Method used to enrich the context of data source documents. Valid value: `CHUNK_ENTITY_EXTRACTION`.
  required final pulumi.Input<String> method,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': method};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(method: pulumi.decodeInput(map['method'], pulumi.decodeString));
  }
}
