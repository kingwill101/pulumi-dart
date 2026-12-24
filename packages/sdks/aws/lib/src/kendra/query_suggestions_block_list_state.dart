// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_suggestions_block_list_source_s3_path.dart';

/// Input properties used for looking up and filtering QuerySuggestionsBlockList resources.
class const QuerySuggestionsBlockListState({
  /// ARN of the block list.
  final pulumi.Input<String?>? arn,

  /// Description for a block list.
  final pulumi.Input<String?>? description,

  /// Identifier of the index for a block list.
  final pulumi.Input<String?>? indexId,

  /// Name for the block list.
  final pulumi.Input<String?>? name,

  /// Unique identifier of the block list.
  final pulumi.Input<String?>? querySuggestionsBlockListId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM (Identity and Access Management) role used to access the block list text file in S3.
  final pulumi.Input<String?>? roleArn,

  /// S3 path where your block list text file is located. See `sourceS3Path` Block for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<QuerySuggestionsBlockListSourceS3Path?>? sourceS3Path,

  /// Current status of the block list.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider's defaultTags configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'indexId': ?indexId,
      'name': ?name,
      'querySuggestionsBlockListId': ?querySuggestionsBlockListId,
      'region': ?region,
      'roleArn': ?roleArn,
      'sourceS3Path':
          ?pulumi.Input.mapOptionalInputValue<
            QuerySuggestionsBlockListSourceS3Path,
            Map<String, dynamic>
          >(sourceS3Path, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeOptionalInput(map['indexId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      querySuggestionsBlockListId: pulumi.decodeOptionalInput(
        map['querySuggestionsBlockListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      sourceS3Path: pulumi.decodeOptionalObjectInput(
        map['sourceS3Path'],
        QuerySuggestionsBlockListSourceS3Path.fromMap,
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
    );
  }
}
