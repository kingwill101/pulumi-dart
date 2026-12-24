// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_retrieval_service_configuration_s3.dart';

class const AgentFlowDefinitionNodeConfigurationRetrievalServiceConfiguration({
  /// Configurations for the Amazon S3 location in which to store the input into the node. See `definition.node.configuration.storage.service_configuration.s3` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationRetrievalServiceConfigurationS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationRetrievalServiceConfigurationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentFlowDefinitionNodeConfigurationRetrievalServiceConfigurationS3
            .fromMap,
      ),
    );
  }
}
