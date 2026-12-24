// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_storage_format_compression_format.dart';
import 'google_cloud_dataplex_v1_storage_format_csv_options.dart';
import 'google_cloud_dataplex_v1_storage_format_iceberg_options.dart';
import 'google_cloud_dataplex_v1_storage_format_json_options.dart';

/// Describes the format of the data within its storage location.
class const GoogleCloudDataplexV1StorageFormat({
  /// Optional. The compression type associated with the stored data. If unspecified, the data is uncompressed.
  final pulumi.Input<GoogleCloudDataplexV1StorageFormatCompressionFormat?>?
  compressionFormat,

  /// Optional. Additional information about CSV formatted data.
  final pulumi.Input<GoogleCloudDataplexV1StorageFormatCsvOptions?>? csv,

  /// Optional. Additional information about iceberg tables.
  final pulumi.Input<GoogleCloudDataplexV1StorageFormatIcebergOptions?>?
  iceberg,

  /// Optional. Additional information about CSV formatted data.
  final pulumi.Input<GoogleCloudDataplexV1StorageFormatJsonOptions?>? json,

  /// The mime type descriptor for the data. Must match the pattern {type}/{subtype}. Supported values: application/x-parquet application/x-avro application/x-orc application/x-tfrecord application/x-parquet+iceberg application/x-avro+iceberg application/x-orc+iceberg application/json application/{subtypes} text/csv text/ image/{image subtype} video/{video subtype} audio/{audio subtype}
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionFormat':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1StorageFormatCompressionFormat,
            String
          >(compressionFormat, (value) => value.wireValue),
      'csv':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1StorageFormatCsvOptions,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
      'iceberg':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1StorageFormatIcebergOptions,
            Map<String, dynamic>
          >(iceberg, (value) => value.toMap()),
      'json':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1StorageFormatJsonOptions,
            Map<String, dynamic>
          >(json, (value) => value.toMap()),
      'mimeType': mimeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionFormat: pulumi.decodeEnumOptionalInput(
        map['compressionFormat'],
        GoogleCloudDataplexV1StorageFormatCompressionFormat.fromValue,
      ),
      csv: pulumi.decodeOptionalObjectInput(
        map['csv'],
        GoogleCloudDataplexV1StorageFormatCsvOptions.fromMap,
      ),
      iceberg: pulumi.decodeOptionalObjectInput(
        map['iceberg'],
        GoogleCloudDataplexV1StorageFormatIcebergOptions.fromMap,
      ),
      json: pulumi.decodeOptionalObjectInput(
        map['json'],
        GoogleCloudDataplexV1StorageFormatJsonOptions.fromMap,
      ),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
