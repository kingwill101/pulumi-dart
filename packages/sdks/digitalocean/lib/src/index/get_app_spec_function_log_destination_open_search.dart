// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_function_log_destination_open_search_basic_auth.dart';

class const GetAppSpecFunctionLogDestinationOpenSearch({
  /// OpenSearch basic auth
  required final pulumi.Input<
    GetAppSpecFunctionLogDestinationOpenSearchBasicAuth
  >
  basicAuth,

  /// The name of the underlying DigitalOcean DBaaS cluster. This is required for production databases. For dev databases, if `clusterName` is not set, a new cluster will be provisioned.
  final pulumi.Input<String?>? clusterName,

  /// OpenSearch API Endpoint. Only HTTPS is supported. Format: https://&lt;host&gt;:&lt;port&gt;.
  final pulumi.Input<String?>? endpoint,

  /// The index name to use for the logs. If not set, the default index name is `logs`.
  final pulumi.Input<String?>? indexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          pulumi.Input.mapInputValue<
            GetAppSpecFunctionLogDestinationOpenSearchBasicAuth,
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
        GetAppSpecFunctionLogDestinationOpenSearchBasicAuth.fromMap,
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
