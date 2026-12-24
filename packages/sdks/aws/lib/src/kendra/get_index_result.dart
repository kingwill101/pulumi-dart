// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_index_capacity_unit.dart';
import 'get_index_document_metadata_configuration_update.dart';
import 'get_index_index_statistic.dart';
import 'get_index_server_side_encryption_configuration.dart';
import 'get_index_user_group_resolution_configuration.dart';
import 'get_index_user_token_configuration.dart';

/// Result data returned by getIndex.
class const GetIndexResult({
  /// ARN of the Index.
  final String? arn,

  /// Block that sets the number of additional document storage and query capacity units that should be used by the index. Detailed below.
  final List<GetIndexCapacityUnit>? capacityUnits,

  /// Unix datetime that the index was created.
  final String? createdAt,

  /// Description of the Index.
  final String? description,

  /// One or more blocks that specify the configuration settings for any metadata applied to the documents in the index. Detailed below.
  final List<GetIndexDocumentMetadataConfigurationUpdate>?
  documentMetadataConfigurationUpdates,

  /// Amazon Kendra edition for the index.
  final String? edition,

  /// When the Status field value is `FAILED`, this contains a message that explains why.
  final String? errorMessage,
  final String? id,

  /// Block that provides information about the number of FAQ questions and answers and the number of text documents indexed. Detailed below.
  final List<GetIndexIndexStatistic>? indexStatistics,

  /// Name of the index field. Minimum length of 1. Maximum length of 30.
  final String? name,
  final String? region,

  /// AWS Identity and Access Management (IAM) role that gives Amazon Kendra permissions to access your Amazon CloudWatch logs and metrics. This is also the role you use when you call the `BatchPutDocument` API to index documents from an Amazon S3 bucket.
  final String? roleArn,

  /// Block that specifies the identifier of the AWS KMS customer managed key (CMK) that's used to encrypt data indexed by Amazon Kendra. Amazon Kendra doesn't support asymmetric CMKs. Detailed below.
  final List<GetIndexServerSideEncryptionConfiguration>?
  serverSideEncryptionConfigurations,

  /// Current status of the index. When the value is `ACTIVE`, the index is ready for use. If the Status field value is `FAILED`, the `errorMessage` field contains a message that explains why.
  final String? status,

  /// Metadata that helps organize the Indices you create.
  final Map<String, String>? tags,

  /// Unix datetime that the index was last updated.
  final String? updatedAt,

  /// User context policy. Valid values are `ATTRIBUTE_FILTER` or `USER_TOKEN`. For more information, refer to [UserContextPolicy](https://docs.aws.amazon.com/kendra/latest/APIReference/API_CreateIndex.html#kendra-CreateIndex-request-UserContextPolicy).
  final String? userContextPolicy,

  /// Block that enables fetching access levels of groups and users from an AWS Single Sign-On identity source. Detailed below.
  final List<GetIndexUserGroupResolutionConfiguration>?
  userGroupResolutionConfigurations,

  /// Block that specifies the user token configuration. Detailed below.
  final List<GetIndexUserTokenConfiguration>? userTokenConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityUnits': ?switch (capacityUnits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIndexCapacityUnit, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createdAt': ?createdAt,
      'description': ?description,
      'documentMetadataConfigurationUpdates':
          ?switch (documentMetadataConfigurationUpdates) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetIndexDocumentMetadataConfigurationUpdate,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'edition': ?edition,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'indexStatistics': ?switch (indexStatistics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetIndexIndexStatistic, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'serverSideEncryptionConfigurations':
          ?switch (serverSideEncryptionConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetIndexServerSideEncryptionConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
      'userContextPolicy': ?userContextPolicy,
      'userGroupResolutionConfigurations':
          ?switch (userGroupResolutionConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetIndexUserGroupResolutionConfiguration,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'userTokenConfigurations': ?switch (userTokenConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetIndexUserTokenConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      capacityUnits: pulumi.decodeOptional(
        map['capacityUnits'],
        (value) => pulumi.decodeObjectList(value, GetIndexCapacityUnit.fromMap),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      documentMetadataConfigurationUpdates: pulumi.decodeOptional(
        map['documentMetadataConfigurationUpdates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexDocumentMetadataConfigurationUpdate.fromMap,
        ),
      ),
      edition: pulumi.decodeOptional(map['edition'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexStatistics: pulumi.decodeOptional(
        map['indexStatistics'],
        (value) =>
            pulumi.decodeObjectList(value, GetIndexIndexStatistic.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      serverSideEncryptionConfigurations: pulumi.decodeOptional(
        map['serverSideEncryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexServerSideEncryptionConfiguration.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userContextPolicy: pulumi.decodeOptional(
        map['userContextPolicy'],
        pulumi.decodeString,
      ),
      userGroupResolutionConfigurations: pulumi.decodeOptional(
        map['userGroupResolutionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexUserGroupResolutionConfiguration.fromMap,
        ),
      ),
      userTokenConfigurations: pulumi.decodeOptional(
        map['userTokenConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexUserTokenConfiguration.fromMap,
        ),
      ),
    );
  }
}
