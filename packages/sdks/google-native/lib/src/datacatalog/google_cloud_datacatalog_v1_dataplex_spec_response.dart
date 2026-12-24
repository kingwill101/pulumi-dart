// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_physical_schema_response.dart';

/// Common Dataplex fields.
class const GoogleCloudDatacatalogV1DataplexSpecResponse({
  /// Fully qualified resource name of an asset in Dataplex, to which the underlying data source (Cloud Storage bucket or BigQuery dataset) of the entity is attached.
  required final pulumi.Input<String> asset,

  /// Compression format of the data, e.g., zip, gzip etc.
  required final pulumi.Input<String> compressionFormat,

  /// Format of the data.
  required final pulumi.Input<GoogleCloudDatacatalogV1PhysicalSchemaResponse>
  dataFormat,

  /// Project ID of the underlying Cloud Storage or BigQuery data. Note that this may not be the same project as the correspondingly Dataplex lake / zone / asset.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asset': asset,
      'compressionFormat': compressionFormat,
      'dataFormat':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1PhysicalSchemaResponse,
            Map<String, dynamic>
          >(dataFormat, (value) => value.toMap()),
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeInput(map['asset'], pulumi.decodeString),
      compressionFormat: pulumi.decodeInput(
        map['compressionFormat'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeObjectInput(
        map['dataFormat'],
        GoogleCloudDatacatalogV1PhysicalSchemaResponse.fromMap,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
