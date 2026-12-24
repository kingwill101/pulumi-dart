// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_database_table_spec_database_view_spec_response.dart';
import 'google_cloud_datacatalog_v1_dataplex_table_spec_response.dart';

/// Specification that applies to a table resource. Valid only for entries with the `TABLE` type.
class const GoogleCloudDatacatalogV1DatabaseTableSpecResponse({
  /// Spec what aplies to tables that are actually views. Not set for "real" tables.
  required final pulumi.Input<
    GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecResponse
  >
  databaseViewSpec,

  /// Fields specific to a Dataplex table and present only in the Dataplex table entries.
  required final pulumi.Input<GoogleCloudDatacatalogV1DataplexTableSpecResponse>
  dataplexTable,

  /// Type of this table.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseViewSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecResponse,
            Map<String, dynamic>
          >(databaseViewSpec, (value) => value.toMap()),
      'dataplexTable':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1DataplexTableSpecResponse,
            Map<String, dynamic>
          >(dataplexTable, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseViewSpec: pulumi.decodeObjectInput(
        map['databaseViewSpec'],
        GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecResponse
            .fromMap,
      ),
      dataplexTable: pulumi.decodeObjectInput(
        map['dataplexTable'],
        GoogleCloudDatacatalogV1DataplexTableSpecResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
