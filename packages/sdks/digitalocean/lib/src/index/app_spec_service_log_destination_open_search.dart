// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_service_log_destination_open_search_basic_auth.dart';

class const AppSpecServiceLogDestinationOpenSearch({
  /// Basic authentication details.
  required final pulumi.Input<AppSpecServiceLogDestinationOpenSearchBasicAuth>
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
            AppSpecServiceLogDestinationOpenSearchBasicAuth,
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
        AppSpecServiceLogDestinationOpenSearchBasicAuth.fromMap,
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
