// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_database_table_spec_database_view_spec_view_type.dart';

/// Specification that applies to database view.
class const GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpec({
  /// Name of a singular table this view reflects one to one.
  final pulumi.Input<String?>? baseTable,

  /// SQL query used to generate this view.
  final pulumi.Input<String?>? sqlQuery,

  /// Type of this view.
  final pulumi.Input<
    GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType?
  >?
  viewType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseTable': ?baseTable,
      'sqlQuery': ?sqlQuery,
      'viewType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType,
            String
          >(viewType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseTable: pulumi.decodeOptionalInput(
        map['baseTable'],
        pulumi.decodeString,
      ),
      sqlQuery: pulumi.decodeOptionalInput(
        map['sqlQuery'],
        pulumi.decodeString,
      ),
      viewType: pulumi.decodeEnumOptionalInput(
        map['viewType'],
        GoogleCloudDatacatalogV1DatabaseTableSpecDatabaseViewSpecViewType
            .fromValue,
      ),
    );
  }
}
