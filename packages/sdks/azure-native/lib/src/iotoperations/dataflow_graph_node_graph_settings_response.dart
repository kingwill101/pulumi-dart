// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_graph_node_configuration_response.dart';

/// DataflowGraph graph node settings.
class const DataflowGraphNodeGraphSettingsResponse({
  /// The artifact name and version to pull. This should be in the format `&lt;artifact-name&gt;:&lt;version&gt;`.
  required final pulumi.Input<String> artifact,

  /// Configuration key-value pairs.
  final pulumi.Input<List<DataflowGraphGraphNodeConfigurationResponse>?>?
  configuration,

  /// Reference to the registry endpoint for pulling the artifact.
  required final pulumi.Input<String> registryEndpointRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifact': artifact,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataflowGraphGraphNodeConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            configuration,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowGraphGraphNodeConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registryEndpointRef': registryEndpointRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifact: pulumi.decodeInput(map['artifact'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        (value) => pulumi.decodeObjectList(
          value,
          DataflowGraphGraphNodeConfigurationResponse.fromMap,
        ),
      ),
      registryEndpointRef: pulumi.decodeInput(
        map['registryEndpointRef'],
        pulumi.decodeString,
      ),
    );
  }
}
