// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_capacity_units.dart';
import 'index_document_metadata_configuration_update.dart';
import 'index_index_statistic.dart';
import 'index_server_side_encryption_configuration.dart';
import 'index_user_group_resolution_configuration.dart';
import 'index_user_token_configurations.dart';

/// Input properties used for looking up and filtering Index resources.
class const IndexState({
  /// ARN of the Index.
  final pulumi.Input<String?>? arn,

  /// Block that sets the number of additional document storage and query capacity units that should be used by the index. Detailed below.
  final pulumi.Input<IndexCapacityUnits?>? capacityUnits,

  /// Unix datetime that the index was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the Index.
  final pulumi.Input<String?>? description,

  /// One or more blocks that specify the configuration settings for any metadata applied to the documents in the index. Minimum number of 0 items. Maximum number of 500 items. If specified, you must define all elements, including those that are provided by default. These index fields are documented at [Amazon Kendra Index documentation](https://docs.aws.amazon.com/kendra/latest/dg/hiw-index.html). For an example resource that defines these default index fields, refer to the default example above. For an example resource that appends additional index fields, refer to the append example above. All arguments for each block must be specified. Note that blocks cannot be removed since index fields cannot be deleted. This argument is detailed below.
  final pulumi.Input<List<IndexDocumentMetadataConfigurationUpdate>?>?
  documentMetadataConfigurationUpdates,

  /// Amazon Kendra edition to use for the index. Choose `DEVELOPER_EDITION` for indexes intended for development, testing, or proof of concept. Use `ENTERPRISE_EDITION` for your production databases. Use `GEN_AI_ENTERPRISE_EDITION` for creating generative AI applications. Once you set the edition for an index, it can't be changed. Defaults to `ENTERPRISE_EDITION`.
  final pulumi.Input<String?>? edition,

  /// When the Status field value is `FAILED`, this contains a message that explains why.
  final pulumi.Input<String?>? errorMessage,

  /// Block that provides information about the number of FAQ questions and answers and the number of text documents indexed. Detailed below.
  final pulumi.Input<List<IndexIndexStatistic>?>? indexStatistics,

  /// Name of the Index.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS Identity and Access Management (IAM) role that gives Amazon Kendra permissions to access your Amazon CloudWatch logs and metrics. This is also the role you use when you call the `BatchPutDocument` API to index documents from an Amazon S3 bucket.
  final pulumi.Input<String?>? roleArn,

  /// Block that specifies the identifier of the AWS KMS customer managed key (CMK) that's used to encrypt data indexed by Amazon Kendra. Amazon Kendra doesn't support asymmetric CMKs. Detailed below.
  final pulumi.Input<IndexServerSideEncryptionConfiguration?>?
  serverSideEncryptionConfiguration,

  /// Current status of the index. When the value is `ACTIVE`, the index is ready for use. If the Status field value is `FAILED`, the `errorMessage` field contains a message that explains why.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the Index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Unix datetime that the index was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// User context policy. Valid values are `ATTRIBUTE_FILTER` or `USER_TOKEN`. For more information, refer to [UserContextPolicy](https://docs.aws.amazon.com/kendra/latest/APIReference/API_CreateIndex.html#kendra-CreateIndex-request-UserContextPolicy). Defaults to `ATTRIBUTE_FILTER`.
  final pulumi.Input<String?>? userContextPolicy,

  /// Block that enables fetching access levels of groups and users from an AWS Single Sign-On identity source. To configure this, see [UserGroupResolutionConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_UserGroupResolutionConfiguration.html). Detailed below.
  final pulumi.Input<IndexUserGroupResolutionConfiguration?>?
  userGroupResolutionConfiguration,

  /// Block that specifies the user token configuration. Detailed below.
  final pulumi.Input<IndexUserTokenConfigurations?>? userTokenConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityUnits':
          ?pulumi.Input.mapOptionalInputValue<
            IndexCapacityUnits,
            Map<String, dynamic>
          >(capacityUnits, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'description': ?description,
      'documentMetadataConfigurationUpdates':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexDocumentMetadataConfigurationUpdate>,
            List<Map<String, dynamic>>
          >(
            documentMetadataConfigurationUpdates,
            (value) =>
                pulumi.Input.encodeList<
                  IndexDocumentMetadataConfigurationUpdate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'edition': ?edition,
      'errorMessage': ?errorMessage,
      'indexStatistics':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexIndexStatistic>,
            List<Map<String, dynamic>>
          >(
            indexStatistics,
            (value) =>
                pulumi.Input.encodeList<
                  IndexIndexStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updatedAt': ?updatedAt,
      'userContextPolicy': ?userContextPolicy,
      'userGroupResolutionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IndexUserGroupResolutionConfiguration,
            Map<String, dynamic>
          >(userGroupResolutionConfiguration, (value) => value.toMap()),
      'userTokenConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            IndexUserTokenConfigurations,
            Map<String, dynamic>
          >(userTokenConfigurations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capacityUnits: pulumi.decodeOptionalObjectInput(
        map['capacityUnits'],
        IndexCapacityUnits.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentMetadataConfigurationUpdates: pulumi.decodeOptionalInput(
        map['documentMetadataConfigurationUpdates'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexDocumentMetadataConfigurationUpdate.fromMap,
        ),
      ),
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      indexStatistics: pulumi.decodeOptionalInput(
        map['indexStatistics'],
        (value) => pulumi.decodeObjectList(value, IndexIndexStatistic.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      serverSideEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryptionConfiguration'],
        IndexServerSideEncryptionConfiguration.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userContextPolicy: pulumi.decodeOptionalInput(
        map['userContextPolicy'],
        pulumi.decodeString,
      ),
      userGroupResolutionConfiguration: pulumi.decodeOptionalObjectInput(
        map['userGroupResolutionConfiguration'],
        IndexUserGroupResolutionConfiguration.fromMap,
      ),
      userTokenConfigurations: pulumi.decodeOptionalObjectInput(
        map['userTokenConfigurations'],
        IndexUserTokenConfigurations.fromMap,
      ),
    );
  }
}
