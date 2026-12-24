// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfigurationFieldMapping({
  /// Name of the field in which Amazon Bedrock stores metadata about the vector store.
  required final pulumi.Input<String> metadataField,

  /// Name of the field in which Amazon Bedrock stores the raw text from your data. The text is split according to the chunking strategy you choose.
  required final pulumi.Input<String> textField,

  /// Name of the field in which Amazon Bedrock stores the vector embeddings for your data sources.
  required final pulumi.Input<String> vectorField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataField': metadataField,
      'textField': textField,
      'vectorField': vectorField,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataField: pulumi.decodeInput(
        map['metadataField'],
        pulumi.decodeString,
      ),
      textField: pulumi.decodeInput(map['textField'], pulumi.decodeString),
      vectorField: pulumi.decodeInput(map['vectorField'], pulumi.decodeString),
    );
  }
}
