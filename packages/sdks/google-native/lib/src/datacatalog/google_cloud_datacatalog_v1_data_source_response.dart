// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_storage_properties_response.dart';

/// Physical location of an entry.
class const GoogleCloudDatacatalogV1DataSourceResponse({
  /// Full name of a resource as defined by the service. For example: `//bigquery.googleapis.com/projects/{PROJECT_ID}/locations/{LOCATION}/datasets/{DATASET_ID}/tables/{TABLE_ID}`
  required final pulumi.Input<String> resource,

  /// Service that physically stores the data.
  required final pulumi.Input<String> service,

  /// Data Catalog entry name, if applicable.
  required final pulumi.Input<String> sourceEntry,

  /// Detailed properties of the underlying storage.
  required final pulumi.Input<GoogleCloudDatacatalogV1StoragePropertiesResponse>
  storageProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': resource,
      'service': service,
      'sourceEntry': sourceEntry,
      'storageProperties':
          pulumi.Input.mapInputValue<
            GoogleCloudDatacatalogV1StoragePropertiesResponse,
            Map<String, dynamic>
          >(storageProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      sourceEntry: pulumi.decodeInput(map['sourceEntry'], pulumi.decodeString),
      storageProperties: pulumi.decodeObjectInput(
        map['storageProperties'],
        GoogleCloudDatacatalogV1StoragePropertiesResponse.fromMap,
      ),
    );
  }
}
