// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_function_log_destination_open_search_basic_auth.dart';

class const AppSpecFunctionLogDestinationOpenSearch({
  /// Basic authentication details.
  required final pulumi.Input<AppSpecFunctionLogDestinationOpenSearchBasicAuth>
  basicAuth,

  /// The name of the underlying DigitalOcean DBaaS cluster. This is required for production databases. For dev databases, if `clusterName` is not set, a new cluster will be provisioned.
  final pulumi.Input<String?>? clusterName,

  /// OpenSearch endpoint.
  final pulumi.Input<String?>? endpoint,

  /// OpenSearch index name.
  final pulumi.Input<String?>? indexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          pulumi.Input.mapInputValue<
            AppSpecFunctionLogDestinationOpenSearchBasicAuth,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'endpoint': ?endpoint,
      'indexName': ?indexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeObjectInput(
        map['basicAuth'],
        AppSpecFunctionLogDestinationOpenSearchBasicAuth.fromMap,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
    );
  }
}
