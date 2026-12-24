// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_s3_compatible_data.dart';
import 'aws_s3_data.dart';
import 'azure_blob_storage_data.dart';
import 'gcs_data.dart';
import 'http_data.dart';
import 'object_conditions.dart';
import 'posix_filesystem.dart';
import 'transfer_manifest.dart';
import 'transfer_options.dart';

/// Configuration for running a transfer.
class const TransferSpec({
  /// An AWS S3 compatible data source.
  final pulumi.Input<AwsS3CompatibleData?>? awsS3CompatibleDataSource,

  /// An AWS S3 data source.
  final pulumi.Input<AwsS3Data?>? awsS3DataSource,

  /// An Azure Blob Storage data source.
  final pulumi.Input<AzureBlobStorageData?>? azureBlobStorageDataSource,

  /// A Cloud Storage data sink.
  final pulumi.Input<GcsData?>? gcsDataSink,

  /// A Cloud Storage data source.
  final pulumi.Input<GcsData?>? gcsDataSource,

  /// For transfers between file systems, specifies a Cloud Storage bucket to be used as an intermediate location through which to transfer data. See [Transfer data between file systems](https://cloud.google.com/storage-transfer/docs/file-to-file) for more information.
  final pulumi.Input<GcsData?>? gcsIntermediateDataLocation,

  /// An HTTP URL data source.
  final pulumi.Input<HttpData?>? httpDataSource,

  /// Only objects that satisfy these object conditions are included in the set of data source and data sink objects. Object conditions based on objects' "last modification time" do not exclude objects in a data sink.
  final pulumi.Input<ObjectConditions?>? objectConditions,

  /// A POSIX Filesystem data sink.
  final pulumi.Input<PosixFilesystem?>? posixDataSink,

  /// A POSIX Filesystem data source.
  final pulumi.Input<PosixFilesystem?>? posixDataSource,

  /// Specifies the agent pool name associated with the posix data sink. When unspecified, the default name is used.
  final pulumi.Input<String?>? sinkAgentPoolName,

  /// Specifies the agent pool name associated with the posix data source. When unspecified, the default name is used.
  final pulumi.Input<String?>? sourceAgentPoolName,

  /// A manifest file provides a list of objects to be transferred from the data source. This field points to the location of the manifest file. Otherwise, the entire source bucket is used. ObjectConditions still apply.
  final pulumi.Input<TransferManifest?>? transferManifest,

  /// If the option delete_objects_unique_in_sink is `true` and time-based object conditions such as 'last modification time' are specified, the request fails with an INVALID_ARGUMENT error.
  final pulumi.Input<TransferOptions?>? transferOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsS3CompatibleDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AwsS3CompatibleData,
            Map<String, dynamic>
          >(awsS3CompatibleDataSource, (value) => value.toMap()),
      'awsS3DataSource':
          ?pulumi.Input.mapOptionalInputValue<AwsS3Data, Map<String, dynamic>>(
            awsS3DataSource,
            (value) => value.toMap(),
          ),
      'azureBlobStorageDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobStorageData,
            Map<String, dynamic>
          >(azureBlobStorageDataSource, (value) => value.toMap()),
      'gcsDataSink':
          ?pulumi.Input.mapOptionalInputValue<GcsData, Map<String, dynamic>>(
            gcsDataSink,
            (value) => value.toMap(),
          ),
      'gcsDataSource':
          ?pulumi.Input.mapOptionalInputValue<GcsData, Map<String, dynamic>>(
            gcsDataSource,
            (value) => value.toMap(),
          ),
      'gcsIntermediateDataLocation':
          ?pulumi.Input.mapOptionalInputValue<GcsData, Map<String, dynamic>>(
            gcsIntermediateDataLocation,
            (value) => value.toMap(),
          ),
      'httpDataSource':
          ?pulumi.Input.mapOptionalInputValue<HttpData, Map<String, dynamic>>(
            httpDataSource,
            (value) => value.toMap(),
          ),
      'objectConditions':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectConditions,
            Map<String, dynamic>
          >(objectConditions, (value) => value.toMap()),
      'posixDataSink':
          ?pulumi.Input.mapOptionalInputValue<
            PosixFilesystem,
            Map<String, dynamic>
          >(posixDataSink, (value) => value.toMap()),
      'posixDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            PosixFilesystem,
            Map<String, dynamic>
          >(posixDataSource, (value) => value.toMap()),
      'sinkAgentPoolName': ?sinkAgentPoolName,
      'sourceAgentPoolName': ?sourceAgentPoolName,
      'transferManifest':
          ?pulumi.Input.mapOptionalInputValue<
            TransferManifest,
            Map<String, dynamic>
          >(transferManifest, (value) => value.toMap()),
      'transferOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferOptions,
            Map<String, dynamic>
          >(transferOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsS3CompatibleDataSource: pulumi.decodeOptionalObjectInput(
        map['awsS3CompatibleDataSource'],
        AwsS3CompatibleData.fromMap,
      ),
      awsS3DataSource: pulumi.decodeOptionalObjectInput(
        map['awsS3DataSource'],
        AwsS3Data.fromMap,
      ),
      azureBlobStorageDataSource: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorageDataSource'],
        AzureBlobStorageData.fromMap,
      ),
      gcsDataSink: pulumi.decodeOptionalObjectInput(
        map['gcsDataSink'],
        GcsData.fromMap,
      ),
      gcsDataSource: pulumi.decodeOptionalObjectInput(
        map['gcsDataSource'],
        GcsData.fromMap,
      ),
      gcsIntermediateDataLocation: pulumi.decodeOptionalObjectInput(
        map['gcsIntermediateDataLocation'],
        GcsData.fromMap,
      ),
      httpDataSource: pulumi.decodeOptionalObjectInput(
        map['httpDataSource'],
        HttpData.fromMap,
      ),
      objectConditions: pulumi.decodeOptionalObjectInput(
        map['objectConditions'],
        ObjectConditions.fromMap,
      ),
      posixDataSink: pulumi.decodeOptionalObjectInput(
        map['posixDataSink'],
        PosixFilesystem.fromMap,
      ),
      posixDataSource: pulumi.decodeOptionalObjectInput(
        map['posixDataSource'],
        PosixFilesystem.fromMap,
      ),
      sinkAgentPoolName: pulumi.decodeOptionalInput(
        map['sinkAgentPoolName'],
        pulumi.decodeString,
      ),
      sourceAgentPoolName: pulumi.decodeOptionalInput(
        map['sourceAgentPoolName'],
        pulumi.decodeString,
      ),
      transferManifest: pulumi.decodeOptionalObjectInput(
        map['transferManifest'],
        TransferManifest.fromMap,
      ),
      transferOptions: pulumi.decodeOptionalObjectInput(
        map['transferOptions'],
        TransferOptions.fromMap,
      ),
    );
  }
}
