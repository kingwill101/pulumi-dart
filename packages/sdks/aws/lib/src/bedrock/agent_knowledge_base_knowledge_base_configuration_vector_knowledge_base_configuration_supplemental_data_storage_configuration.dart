// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_vector_knowledge_base_configuration_supplemental_data_storage_configuration_storage_location.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfiguration({
  /// Storage location specification for images extracted from multimodal documents in your data source. See `storageLocation` Block for details.
  required final pulumi.Input<
    List<
      AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfigurationStorageLocation
    >
  >
  storageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storageLocations':
          pulumi.Input.mapInputValue<
            List<
              AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfigurationStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            storageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfigurationStorageLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageLocations: pulumi.decodeInput(
        map['storageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfigurationStorageLocation
              .fromMap,
        ),
      ),
    );
  }
}
