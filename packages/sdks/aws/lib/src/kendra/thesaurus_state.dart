// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thesaurus_source_s3_path.dart';

/// Input properties used for looking up and filtering Thesaurus resources.
class const ThesaurusState({
  /// ARN of the thesaurus.
  final pulumi.Input<String?>? arn,

  /// Description for a thesaurus.
  final pulumi.Input<String?>? description,

  /// Identifier of the index for a thesaurus.
  final pulumi.Input<String?>? indexId,

  /// Name for the thesaurus.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM (Identity and Access Management) role used to access the thesaurus file in S3.
  final pulumi.Input<String?>? roleArn,

  /// S3 path where your thesaurus file sits in S3. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ThesaurusSourceS3Path?>? sourceS3Path,

  /// Current status of the thesaurus.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Unique identifier of the thesaurus.
  final pulumi.Input<String?>? thesaurusId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'indexId': ?indexId,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'sourceS3Path':
          ?pulumi.Input.mapOptionalInputValue<
            ThesaurusSourceS3Path,
            Map<String, dynamic>
          >(sourceS3Path, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'thesaurusId': ?thesaurusId,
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      sourceS3Path: pulumi.decodeOptionalObjectInput(
        map['sourceS3Path'],
        ThesaurusSourceS3Path.fromMap,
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
      thesaurusId: pulumi.decodeOptionalInput(
        map['thesaurusId'],
        pulumi.decodeString,
      ),
    );
  }
}
