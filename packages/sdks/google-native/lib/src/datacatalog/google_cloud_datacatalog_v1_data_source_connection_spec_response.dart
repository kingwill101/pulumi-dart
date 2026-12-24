// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_big_query_connection_spec_response.dart';

/// Specification that applies to a data source connection. Valid only for entries with the `DATA_SOURCE_CONNECTION` type. Only one of internal specs can be set at the time, and cannot be changed later.
class const GoogleCloudDatacatalogV1DataSourceConnectionSpecResponse({
  /// Fields specific to BigQuery connections.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1BigQueryConnectionSpecResponse
  >
  bigqueryConnectionSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryConnectionSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1BigQueryConnectionSpecResponse,
            Map<String, dynamic>
          >(bigqueryConnectionSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryConnectionSpec: pulumi.decodeObjectInput(
        map['bigqueryConnectionSpec'],
        GoogleCloudDatacatalogV1BigQueryConnectionSpecResponse.fromMap,
      ),
    );
  }
}
