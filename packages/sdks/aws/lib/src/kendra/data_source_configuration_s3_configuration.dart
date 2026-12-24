// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_configuration_s3_configuration_access_control_list_configuration.dart';
import 'data_source_configuration_s3_configuration_documents_metadata_configuration.dart';

class const DataSourceConfigurationS3Configuration({
  /// Path to the S3 bucket that contains the user context filtering files for the data source. For the format of the file, see [Access control for S3 data sources](https://docs.aws.amazon.com/kendra/latest/dg/s3-acl.html). Detailed below.
  final pulumi.Input<
    DataSourceConfigurationS3ConfigurationAccessControlListConfiguration?
  >?
  accessControlListConfiguration,

  /// Name of the bucket that contains the documents.
  required final pulumi.Input<String> bucketName,

  /// Block that defines the Document metadata files that contain information such as the document access control information, source URI, document author, and custom attributes. Each metadata file contains metadata about a single document. Detailed below.
  final pulumi.Input<
    DataSourceConfigurationS3ConfigurationDocumentsMetadataConfiguration?
  >?
  documentsMetadataConfiguration,

  /// List of glob patterns for documents that should not be indexed. If a document that matches an inclusion prefix or inclusion pattern also matches an exclusion pattern, the document is not indexed. Refer to [Exclusion Patterns for more examples](https://docs.aws.amazon.com/kendra/latest/dg/API_S3DataSourceConfiguration.html#Kendra-Type-S3DataSourceConfiguration-ExclusionPatterns).
  final pulumi.Input<List<String>?>? exclusionPatterns,

  /// List of glob patterns for documents that should be indexed. If a document that matches an inclusion pattern also matches an exclusion pattern, the document is not indexed. Refer to [Inclusion Patterns for more examples](https://docs.aws.amazon.com/kendra/latest/dg/API_S3DataSourceConfiguration.html#Kendra-Type-S3DataSourceConfiguration-InclusionPatterns).
  final pulumi.Input<List<String>?>? inclusionPatterns,

  /// List of S3 prefixes for the documents that should be included in the index.
  final pulumi.Input<List<String>?>? inclusionPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlListConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationS3ConfigurationAccessControlListConfiguration,
            Map<String, dynamic>
          >(accessControlListConfiguration, (value) => value.toMap()),
      'bucketName': bucketName,
      'documentsMetadataConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationS3ConfigurationDocumentsMetadataConfiguration,
            Map<String, dynamic>
          >(documentsMetadataConfiguration, (value) => value.toMap()),
      'exclusionPatterns': ?exclusionPatterns,
      'inclusionPatterns': ?inclusionPatterns,
      'inclusionPrefixes': ?inclusionPrefixes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlListConfiguration: pulumi.decodeOptionalObjectInput(
        map['accessControlListConfiguration'],
        DataSourceConfigurationS3ConfigurationAccessControlListConfiguration
            .fromMap,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      documentsMetadataConfiguration: pulumi.decodeOptionalObjectInput(
        map['documentsMetadataConfiguration'],
        DataSourceConfigurationS3ConfigurationDocumentsMetadataConfiguration
            .fromMap,
      ),
      exclusionPatterns: pulumi.decodeOptionalInput(
        map['exclusionPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inclusionPatterns: pulumi.decodeOptionalInput(
        map['inclusionPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inclusionPrefixes: pulumi.decodeOptionalInput(
        map['inclusionPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
