// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_neptune_analytics_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfiguration({
  /// Names of the fields to which to map information about the vector store. See `storage_configuration.neptune_analytics_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfigurationFieldMapping
  >
  fieldMapping,

  /// ARN of the Neptune Analytics vector store.
  required final pulumi.Input<String> graphArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'graphArn': graphArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationNeptuneAnalyticsConfigurationFieldMapping
            .fromMap,
      ),
      graphArn: pulumi.decodeInput(map['graphArn'], pulumi.decodeString),
    );
  }
}
