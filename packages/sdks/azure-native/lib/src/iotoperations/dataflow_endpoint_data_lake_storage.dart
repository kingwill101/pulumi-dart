// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'batching_configuration.dart';
import 'dataflow_endpoint_data_lake_storage_authentication.dart';

/// Azure Data Lake endpoint properties
class const DataflowEndpointDataLakeStorage({
  /// Authentication configuration. NOTE - only authentication property is allowed per entry.
  required final pulumi.Input<DataflowEndpointDataLakeStorageAuthentication>
  authentication,

  /// Azure Data Lake endpoint batching configuration.
  final pulumi.Input<BatchingConfiguration?>? batching,

  /// Host of the Azure Data Lake in the form of &lt;account&gt;.blob.core.windows.net .
  required final pulumi.Input<String> host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataflowEndpointDataLakeStorageAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'batching':
          ?pulumi.Input.mapOptionalInputValue<
            BatchingConfiguration,
            Map<String, dynamic>
          >(batching, (value) => value.toMap()),
      'host': host,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataflowEndpointDataLakeStorageAuthentication.fromMap,
      ),
      batching: pulumi.decodeOptionalObjectInput(
        map['batching'],
        BatchingConfiguration.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
    );
  }
}
