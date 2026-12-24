// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_transfer_spec_aws_s3_compatible_data_source.dart';
import 'transfer_job_transfer_spec_aws_s3_data_source.dart';
import 'transfer_job_transfer_spec_azure_blob_storage_data_source.dart';
import 'transfer_job_transfer_spec_gcs_data_sink.dart';
import 'transfer_job_transfer_spec_gcs_data_source.dart';
import 'transfer_job_transfer_spec_hdfs_data_source.dart';
import 'transfer_job_transfer_spec_http_data_source.dart';
import 'transfer_job_transfer_spec_object_conditions.dart';
import 'transfer_job_transfer_spec_posix_data_sink.dart';
import 'transfer_job_transfer_spec_posix_data_source.dart';
import 'transfer_job_transfer_spec_transfer_manifest.dart';
import 'transfer_job_transfer_spec_transfer_options.dart';

class const TransferJobTransferSpec({
  /// An AWS S3 Compatible data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecAwsS3CompatibleDataSource?>?
  awsS3CompatibleDataSource,

  /// An AWS S3 data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecAwsS3DataSource?>? awsS3DataSource,

  /// An Azure Blob Storage data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecAzureBlobStorageDataSource?>?
  azureBlobStorageDataSource,

  /// A Google Cloud Storage data sink. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecGcsDataSink?>? gcsDataSink,

  /// A Google Cloud Storage data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecGcsDataSource?>? gcsDataSource,

  /// An HDFS data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecHdfsDataSource?>? hdfsDataSource,

  /// A HTTP URL data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecHttpDataSource?>? httpDataSource,

  /// Only objects that satisfy these object conditions are included in the set of data source and data sink objects. Object conditions based on objects' `lastModificationTime` do not exclude objects in a data sink. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecObjectConditions?>?
  objectConditions,

  /// A POSIX data sink. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecPosixDataSink?>? posixDataSink,

  /// A POSIX filesystem data source. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecPosixDataSource?>? posixDataSource,

  /// Specifies the agent pool name associated with the posix data sink. When unspecified, the default name is used.
  final pulumi.Input<String?>? sinkAgentPoolName,

  /// Specifies the agent pool name associated with the posix data source. When unspecified, the default name is used.
  final pulumi.Input<String?>? sourceAgentPoolName,

  /// Use a manifest file to limit which object are transferred. See [Storage Transfer Service manifest file format](https://cloud.google.com/storage-transfer/docs/manifest). Structure documented below.
  final pulumi.Input<TransferJobTransferSpecTransferManifest?>?
  transferManifest,

  /// Characteristics of how to treat files from datasource and sink during job. If the option `deleteObjectsUniqueInSink` is true, object conditions based on objects' `lastModificationTime` are ignored and do not exclude objects in a data source or a data sink. Structure documented below.
  final pulumi.Input<TransferJobTransferSpecTransferOptions?>? transferOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsS3CompatibleDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAwsS3CompatibleDataSource,
            Map<String, dynamic>
          >(awsS3CompatibleDataSource, (value) => value.toMap()),
      'awsS3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAwsS3DataSource,
            Map<String, dynamic>
          >(awsS3DataSource, (value) => value.toMap()),
      'azureBlobStorageDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAzureBlobStorageDataSource,
            Map<String, dynamic>
          >(azureBlobStorageDataSource, (value) => value.toMap()),
      'gcsDataSink':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecGcsDataSink,
            Map<String, dynamic>
          >(gcsDataSink, (value) => value.toMap()),
      'gcsDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecGcsDataSource,
            Map<String, dynamic>
          >(gcsDataSource, (value) => value.toMap()),
      'hdfsDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecHdfsDataSource,
            Map<String, dynamic>
          >(hdfsDataSource, (value) => value.toMap()),
      'httpDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecHttpDataSource,
            Map<String, dynamic>
          >(httpDataSource, (value) => value.toMap()),
      'objectConditions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecObjectConditions,
            Map<String, dynamic>
          >(objectConditions, (value) => value.toMap()),
      'posixDataSink':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecPosixDataSink,
            Map<String, dynamic>
          >(posixDataSink, (value) => value.toMap()),
      'posixDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecPosixDataSource,
            Map<String, dynamic>
          >(posixDataSource, (value) => value.toMap()),
      'sinkAgentPoolName': ?sinkAgentPoolName,
      'sourceAgentPoolName': ?sourceAgentPoolName,
      'transferManifest':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecTransferManifest,
            Map<String, dynamic>
          >(transferManifest, (value) => value.toMap()),
      'transferOptions':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecTransferOptions,
            Map<String, dynamic>
          >(transferOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsS3CompatibleDataSource: pulumi.decodeOptionalObjectInput(
        map['awsS3CompatibleDataSource'],
        TransferJobTransferSpecAwsS3CompatibleDataSource.fromMap,
      ),
      awsS3DataSource: pulumi.decodeOptionalObjectInput(
        map['awsS3DataSource'],
        TransferJobTransferSpecAwsS3DataSource.fromMap,
      ),
      azureBlobStorageDataSource: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorageDataSource'],
        TransferJobTransferSpecAzureBlobStorageDataSource.fromMap,
      ),
      gcsDataSink: pulumi.decodeOptionalObjectInput(
        map['gcsDataSink'],
        TransferJobTransferSpecGcsDataSink.fromMap,
      ),
      gcsDataSource: pulumi.decodeOptionalObjectInput(
        map['gcsDataSource'],
        TransferJobTransferSpecGcsDataSource.fromMap,
      ),
      hdfsDataSource: pulumi.decodeOptionalObjectInput(
        map['hdfsDataSource'],
        TransferJobTransferSpecHdfsDataSource.fromMap,
      ),
      httpDataSource: pulumi.decodeOptionalObjectInput(
        map['httpDataSource'],
        TransferJobTransferSpecHttpDataSource.fromMap,
      ),
      objectConditions: pulumi.decodeOptionalObjectInput(
        map['objectConditions'],
        TransferJobTransferSpecObjectConditions.fromMap,
      ),
      posixDataSink: pulumi.decodeOptionalObjectInput(
        map['posixDataSink'],
        TransferJobTransferSpecPosixDataSink.fromMap,
      ),
      posixDataSource: pulumi.decodeOptionalObjectInput(
        map['posixDataSource'],
        TransferJobTransferSpecPosixDataSource.fromMap,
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
        TransferJobTransferSpecTransferManifest.fromMap,
      ),
      transferOptions: pulumi.decodeOptionalObjectInput(
        map['transferOptions'],
        TransferJobTransferSpecTransferOptions.fromMap,
      ),
    );
  }
}
