// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_retrieval_service_configuration.dart';

class const AgentFlowDefinitionNodeConfigurationRetrieval({
  /// Configurations for the service to use for storing the input into the node. See `definition.node.configuration.storage.service_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationRetrievalServiceConfiguration?
  >?
  serviceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationRetrievalServiceConfiguration,
            Map<String, dynamic>
          >(serviceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceConfiguration: pulumi.decodeOptionalObjectInput(
        map['serviceConfiguration'],
        AgentFlowDefinitionNodeConfigurationRetrievalServiceConfiguration
            .fromMap,
      ),
    );
  }
}
