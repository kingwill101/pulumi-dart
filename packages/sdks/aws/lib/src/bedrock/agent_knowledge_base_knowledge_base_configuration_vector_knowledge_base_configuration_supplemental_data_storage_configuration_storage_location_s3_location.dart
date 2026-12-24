// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfigurationStorageLocationS3Location({
  /// URI of the location.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uri: pulumi.decodeInput(map['uri'], pulumi.decodeString));
  }
}
