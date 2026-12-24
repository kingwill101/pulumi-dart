// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batching_configuration_response.dart';
import 'dataflow_endpoint_data_explorer_authentication_response.dart';

/// Azure Data Explorer endpoint properties
class const DataflowEndpointDataExplorerResponse({
  /// Authentication configuration. NOTE - only authentication property is allowed per entry.
  required final pulumi.Input<
    DataflowEndpointDataExplorerAuthenticationResponse
  >
  authentication,

  /// Azure Data Explorer endpoint batching configuration.
  final pulumi.Input<BatchingConfigurationResponse?>? batching,

  /// Database name.
  required final pulumi.Input<String> database,

  /// Host of the Azure Data Explorer in the form of &lt;cluster&gt;.&lt;region&gt;.kusto.windows.net .
  required final pulumi.Input<String> host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataflowEndpointDataExplorerAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            BatchingConfigurationResponse,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'database': database,
      'host': host,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataflowEndpointDataExplorerAuthenticationResponse.fromMap,
      ),
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        BatchingConfigurationResponse.fromMap,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
    );
  }
}
