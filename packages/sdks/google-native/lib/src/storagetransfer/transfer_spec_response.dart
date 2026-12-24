// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_s3_compatible_data_response.dart';
import 'aws_s3_data_response.dart';
import 'azure_blob_storage_data_response.dart';
import 'gcs_data_response.dart';
import 'http_data_response.dart';
import 'object_conditions_response.dart';
import 'posix_filesystem_response.dart';
import 'transfer_manifest_response.dart';
import 'transfer_options_response.dart';

/// Configuration for running a transfer.
class const TransferSpecResponse({
  /// An AWS S3 compatible data source.
  required final pulumi.Input<AwsS3CompatibleDataResponse>
  awsS3CompatibleDataSource,

  /// An AWS S3 data source.
  required final pulumi.Input<AwsS3DataResponse> awsS3DataSource,

  /// An Azure Blob Storage data source.
  required final pulumi.Input<AzureBlobStorageDataResponse>
  azureBlobStorageDataSource,

  /// A Cloud Storage data sink.
  required final pulumi.Input<GcsDataResponse> gcsDataSink,

  /// A Cloud Storage data source.
  required final pulumi.Input<GcsDataResponse> gcsDataSource,

  /// For transfers between file systems, specifies a Cloud Storage bucket to be used as an intermediate location through which to transfer data. See [Transfer data between file systems](https://cloud.google.com/storage-transfer/docs/file-to-file) for more information.
  required final pulumi.Input<GcsDataResponse> gcsIntermediateDataLocation,

  /// An HTTP URL data source.
  required final pulumi.Input<HttpDataResponse> httpDataSource,

  /// Only objects that satisfy these object conditions are included in the set of data source and data sink objects. Object conditions based on objects' "last modification time" do not exclude objects in a data sink.
  required final pulumi.Input<ObjectConditionsResponse> objectConditions,

  /// A POSIX Filesystem data sink.
  required final pulumi.Input<PosixFilesystemResponse> posixDataSink,

  /// A POSIX Filesystem data source.
  required final pulumi.Input<PosixFilesystemResponse> posixDataSource,

  /// Specifies the agent pool name associated with the posix data sink. When unspecified, the default name is used.
  required final pulumi.Input<String> sinkAgentPoolName,

  /// Specifies the agent pool name associated with the posix data source. When unspecified, the default name is used.
  required final pulumi.Input<String> sourceAgentPoolName,

  /// A manifest file provides a list of objects to be transferred from the data source. This field points to the location of the manifest file. Otherwise, the entire source bucket is used. ObjectConditions still apply.
  required final pulumi.Input<TransferManifestResponse> transferManifest,

  /// If the option delete_objects_unique_in_sink is `true` and time-based object conditions such as 'last modification time' are specified, the request fails with an INVALID_ARGUMENT error.
  required final pulumi.Input<TransferOptionsResponse> transferOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsS3CompatibleDataSource':
          pulumi.Input.mapInputValue<
            AwsS3CompatibleDataResponse,
            Map<String, dynamic>
          >(awsS3CompatibleDataSource, (value) => value.toMap()),
      'awsS3DataSource':
          pulumi.Input.mapInputValue<AwsS3DataResponse, Map<String, dynamic>>(
            awsS3DataSource,
            (value) => value.toMap(),
          ),
      'azureBlobStorageDataSource':
          pulumi.Input.mapInputValue<
            AzureBlobStorageDataResponse,
            Map<String, dynamic>
          >(azureBlobStorageDataSource, (value) => value.toMap()),
      'gcsDataSink':
          pulumi.Input.mapInputValue<GcsDataResponse, Map<String, dynamic>>(
            gcsDataSink,
            (value) => value.toMap(),
          ),
      'gcsDataSource':
          pulumi.Input.mapInputValue<GcsDataResponse, Map<String, dynamic>>(
            gcsDataSource,
            (value) => value.toMap(),
          ),
      'gcsIntermediateDataLocation':
          pulumi.Input.mapInputValue<GcsDataResponse, Map<String, dynamic>>(
            gcsIntermediateDataLocation,
            (value) => value.toMap(),
          ),
      'httpDataSource':
          pulumi.Input.mapInputValue<HttpDataResponse, Map<String, dynamic>>(
            httpDataSource,
            (value) => value.toMap(),
          ),
      'objectConditions':
          pulumi.Input.mapInputValue<
            ObjectConditionsResponse,
            Map<String, dynamic>
          >(objectConditions, (value) => value.toMap()),
      'posixDataSink':
          pulumi.Input.mapInputValue<
            PosixFilesystemResponse,
            Map<String, dynamic>
          >(posixDataSink, (value) => value.toMap()),
      'posixDataSource':
          pulumi.Input.mapInputValue<
            PosixFilesystemResponse,
            Map<String, dynamic>
          >(posixDataSource, (value) => value.toMap()),
      'sinkAgentPoolName': sinkAgentPoolName,
      'sourceAgentPoolName': sourceAgentPoolName,
      'transferManifest':
          pulumi.Input.mapInputValue<
            TransferManifestResponse,
            Map<String, dynamic>
          >(transferManifest, (value) => value.toMap()),
      'transferOptions':
          pulumi.Input.mapInputValue<
            TransferOptionsResponse,
            Map<String, dynamic>
          >(transferOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsS3CompatibleDataSource: pulumi.decodeObjectInput(
        map['awsS3CompatibleDataSource'],
        AwsS3CompatibleDataResponse.fromMap,
      ),
      awsS3DataSource: pulumi.decodeObjectInput(
        map['awsS3DataSource'],
        AwsS3DataResponse.fromMap,
      ),
      azureBlobStorageDataSource: pulumi.decodeObjectInput(
        map['azureBlobStorageDataSource'],
        AzureBlobStorageDataResponse.fromMap,
      ),
      gcsDataSink: pulumi.decodeObjectInput(
        map['gcsDataSink'],
        GcsDataResponse.fromMap,
      ),
      gcsDataSource: pulumi.decodeObjectInput(
        map['gcsDataSource'],
        GcsDataResponse.fromMap,
      ),
      gcsIntermediateDataLocation: pulumi.decodeObjectInput(
        map['gcsIntermediateDataLocation'],
        GcsDataResponse.fromMap,
      ),
      httpDataSource: pulumi.decodeObjectInput(
        map['httpDataSource'],
        HttpDataResponse.fromMap,
      ),
      objectConditions: pulumi.decodeObjectInput(
        map['objectConditions'],
        ObjectConditionsResponse.fromMap,
      ),
      posixDataSink: pulumi.decodeObjectInput(
        map['posixDataSink'],
        PosixFilesystemResponse.fromMap,
      ),
      posixDataSource: pulumi.decodeObjectInput(
        map['posixDataSource'],
        PosixFilesystemResponse.fromMap,
      ),
      sinkAgentPoolName: pulumi.decodeInput(
        map['sinkAgentPoolName'],
        pulumi.decodeString,
      ),
      sourceAgentPoolName: pulumi.decodeInput(
        map['sourceAgentPoolName'],
        pulumi.decodeString,
      ),
      transferManifest: pulumi.decodeObjectInput(
        map['transferManifest'],
        TransferManifestResponse.fromMap,
      ),
      transferOptions: pulumi.decodeObjectInput(
        map['transferOptions'],
        TransferOptionsResponse.fromMap,
      ),
    );
  }
}
