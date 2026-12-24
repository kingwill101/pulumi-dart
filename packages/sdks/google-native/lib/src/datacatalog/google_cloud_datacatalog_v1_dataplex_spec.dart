// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_physical_schema.dart';

/// Common Dataplex fields.
class const GoogleCloudDatacatalogV1DataplexSpec({
  /// Fully qualified resource name of an asset in Dataplex, to which the underlying data source (Cloud Storage bucket or BigQuery dataset) of the entity is attached.
  final pulumi.Input<String?>? asset,

  /// Compression format of the data, e.g., zip, gzip etc.
  final pulumi.Input<String?>? compressionFormat,

  /// Format of the data.
  final pulumi.Input<GoogleCloudDatacatalogV1PhysicalSchema?>? dataFormat,

  /// Project ID of the underlying Cloud Storage or BigQuery data. Note that this may not be the same project as the correspondingly Dataplex lake / zone / asset.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asset': ?asset,
      'compressionFormat': ?compressionFormat,
      'dataFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1PhysicalSchema,
            Map<String, dynamic>
          >(dataFormat, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeOptionalInput(map['asset'], pulumi.decodeString),
      compressionFormat: pulumi.decodeOptionalInput(
        map['compressionFormat'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeOptionalObjectInput(
        map['dataFormat'],
        GoogleCloudDatacatalogV1PhysicalSchema.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
