// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_storage_format_csv_options_response.dart';
import 'google_cloud_dataplex_v1_storage_format_iceberg_options_response.dart';
import 'google_cloud_dataplex_v1_storage_format_json_options_response.dart';

/// Describes the format of the data within its storage location.
class const GoogleCloudDataplexV1StorageFormatResponse({
  /// Optional. The compression type associated with the stored data. If unspecified, the data is uncompressed.
  required final pulumi.Input<String> compressionFormat,

  /// Optional. Additional information about CSV formatted data.
  required final pulumi.Input<
    GoogleCloudDataplexV1StorageFormatCsvOptionsResponse
  >
  csv,

  /// The data format associated with the stored data, which represents content type values. The value is inferred from mime type.
  required final pulumi.Input<String> format,

  /// Optional. Additional information about iceberg tables.
  required final pulumi.Input<
    GoogleCloudDataplexV1StorageFormatIcebergOptionsResponse
  >
  iceberg,

  /// Optional. Additional information about CSV formatted data.
  required final pulumi.Input<
    GoogleCloudDataplexV1StorageFormatJsonOptionsResponse
  >
  json,

  /// The mime type descriptor for the data. Must match the pattern {type}/{subtype}. Supported values: application/x-parquet application/x-avro application/x-orc application/x-tfrecord application/x-parquet+iceberg application/x-avro+iceberg application/x-orc+iceberg application/json application/{subtypes} text/csv text/ image/{image subtype} video/{video subtype} audio/{audio subtype}
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionFormat': compressionFormat,
      'csv':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1StorageFormatCsvOptionsResponse,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
      'format': format,
      'iceberg':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1StorageFormatIcebergOptionsResponse,
            Map<String, dynamic>
          >(iceberg, (value) => value.toMap()),
      'json':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1StorageFormatJsonOptionsResponse,
            Map<String, dynamic>
          >(json, (value) => value.toMap()),
      'mimeType': mimeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionFormat: pulumi.decodeInput(
        map['compressionFormat'],
        pulumi.decodeString,
      ),
      csv: pulumi.decodeObjectInput(
        map['csv'],
        GoogleCloudDataplexV1StorageFormatCsvOptionsResponse.fromMap,
      ),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      iceberg: pulumi.decodeObjectInput(
        map['iceberg'],
        GoogleCloudDataplexV1StorageFormatIcebergOptionsResponse.fromMap,
      ),
      json: pulumi.decodeObjectInput(
        map['json'],
        GoogleCloudDataplexV1StorageFormatJsonOptionsResponse.fromMap,
      ),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
