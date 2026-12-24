// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_dataplex_external_table_response.dart';
import 'google_cloud_datacatalog_v1_dataplex_spec_response.dart';

/// Entry specification for a Dataplex table.
class const GoogleCloudDatacatalogV1DataplexTableSpecResponse({
  /// Common Dataplex fields.
  required final pulumi.Input<GoogleCloudDatacatalogV1DataplexSpecResponse>
  dataplexSpec,

  /// List of external tables registered by Dataplex in other systems based on the same underlying data. External tables allow to query this data in those systems.
  required final pulumi.Input<
    List<GoogleCloudDatacatalogV1DataplexExternalTableResponse>
  >
  externalTables,

  /// Indicates if the table schema is managed by the user or not.
  required final pulumi.Input<bool> userManaged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataplexSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1DataplexSpecResponse,
            Map<String, dynamic>
          >(dataplexSpec, (value) => value.toMap()),
      'externalTables':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDatacatalogV1DataplexExternalTableResponse>,
            List<Map<String, dynamic>>
          >(
            externalTables,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogV1DataplexExternalTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userManaged': userManaged,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataplexSpec: pulumi.decodeObjectInput(
        map['dataplexSpec'],
        GoogleCloudDatacatalogV1DataplexSpecResponse.fromMap,
      ),
      externalTables: pulumi.decodeInput(
        map['externalTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogV1DataplexExternalTableResponse.fromMap,
        ),
      ),
      userManaged: pulumi.decodeInput(map['userManaged'], pulumi.decodeBool),
    );
  }
}
