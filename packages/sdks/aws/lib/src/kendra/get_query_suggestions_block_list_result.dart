// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_query_suggestions_block_list_source_s3_path.dart';

/// Result data returned by getQuerySuggestionsBlockList.
class const GetQuerySuggestionsBlockListResult({
  /// ARN of the block list.
  final String? arn,

  /// Date-time a block list was created.
  final String? createdAt,

  /// Description for the block list.
  final String? description,

  /// Error message containing details if there are issues processing the block list.
  final String? errorMessage,

  /// Current size of the block list text file in S3.
  final int? fileSizeBytes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? indexId,

  /// Current number of valid, non-empty words or phrases in the block list text file.
  final int? itemCount,

  /// Name of the block list.
  final String? name,
  final String? querySuggestionsBlockListId,
  final String? region,

  /// ARN of a role with permission to access the S3 bucket that contains the block list. For more information, see [IAM Roles for Amazon Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
  final String? roleArn,

  /// S3 location of the block list input data. Detailed below.
  final List<GetQuerySuggestionsBlockListSourceS3Path>? sourceS3Paths,

  /// Current status of the block list. When the value is `ACTIVE`, the block list is ready for use.
  final String? status,

  /// Metadata that helps organize the block list you create.
  final Map<String, String>? tags,

  /// Date and time that the block list was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'description': ?description,
      'errorMessage': ?errorMessage,
      'fileSizeBytes': ?fileSizeBytes,
      'id': ?id,
      'indexId': ?indexId,
      'itemCount': ?itemCount,
      'name': ?name,
      'querySuggestionsBlockListId': ?querySuggestionsBlockListId,
      'region': ?region,
      'roleArn': ?roleArn,
      'sourceS3Paths': ?switch (sourceS3Paths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQuerySuggestionsBlockListSourceS3Path,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      fileSizeBytes: pulumi.decodeOptional(
        map['fileSizeBytes'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexId: pulumi.decodeOptional(map['indexId'], pulumi.decodeString),
      itemCount: pulumi.decodeOptional(map['itemCount'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      querySuggestionsBlockListId: pulumi.decodeOptional(
        map['querySuggestionsBlockListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      sourceS3Paths: pulumi.decodeOptional(
        map['sourceS3Paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQuerySuggestionsBlockListSourceS3Path.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
