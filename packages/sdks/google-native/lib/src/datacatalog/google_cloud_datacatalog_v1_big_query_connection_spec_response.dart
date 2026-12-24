// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_cloud_sql_big_query_connection_spec_response.dart';

/// Specification for the BigQuery connection.
class const GoogleCloudDatacatalogV1BigQueryConnectionSpecResponse({
  /// Specification for the BigQuery connection to a Cloud SQL instance.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpecResponse
  >
  cloudSql,

  /// The type of the BigQuery connection.
  required final pulumi.Input<String> connectionType,

  /// True if there are credentials attached to the BigQuery connection; false otherwise.
  required final pulumi.Input<bool> hasCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSql':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpecResponse,
            Map<String, dynamic>
          >(cloudSql, (value) => value.toMap()),
      'connectionType': connectionType,
      'hasCredential': hasCredential,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSql: pulumi.decodeObjectInput(
        map['cloudSql'],
        GoogleCloudDatacatalogV1CloudSqlBigQueryConnectionSpecResponse.fromMap,
      ),
      connectionType: pulumi.decodeInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      hasCredential: pulumi.decodeInput(
        map['hasCredential'],
        pulumi.decodeBool,
      ),
    );
  }
}
