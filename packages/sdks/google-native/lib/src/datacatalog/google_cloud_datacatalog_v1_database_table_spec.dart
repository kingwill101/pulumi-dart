// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_database_table_spec_database_view_spec.dart';
import 'google_cloud_datacatalog_v1_database_table_spec_type.dart';

/// Specification that applies to a table resource. Valid only for entries with the `TABLE` type.
class const GoogleCloudDatacatalogV1DatabaseTableSpec({
  /// Spec what aplies to tables that are actually views. Not set for "real" tables.
  final pulumi.Input<
    GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec?
  >?
  databaseViewSpec,

  /// Type of this table.
  final pulumi.Input<GoogleCloudDatacatalogV1DatabaseTableSpecType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseViewSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec,
            Map<String, dynamic>
          >(databaseViewSpec, (value) => value.toMap()),
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DatabaseTableSpecType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseViewSpec: pulumi.decodeOptionalObjectInput(
        map['databaseViewSpec'],
        GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDatacatalogV1DatabaseTableSpecType.fromValue,
      ),
    );
  }
}
