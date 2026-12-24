// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_thesaurus_source_s3_path.dart';

/// Result data returned by getThesaurus.
class const GetThesaurusResult({
  /// ARN of the Thesaurus.
  final String? arn,

  /// Unix datetime that the Thesaurus was created.
  final String? createdAt,

  /// Description of the Thesaurus.
  final String? description,

  /// When the `status` field value is `FAILED`, this contains a message that explains why.
  final String? errorMessage,

  /// Size of the Thesaurus file in bytes.
  final int? fileSizeBytes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? indexId,

  /// Name of the Thesaurus.
  final String? name,
  final String? region,

  /// ARN of a role with permission to access the S3 bucket that contains the Thesaurus. For more information, see [IAM Roles for Amazon Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
  final String? roleArn,

  /// S3 location of the Thesaurus input data. Detailed below.
  final List<GetThesaurusSourceS3Path>? sourceS3Paths,

  /// Status of the Thesaurus. It is ready to use when the status is `ACTIVE`.
  final String? status,

  /// Number of synonym rules in the Thesaurus file.
  final int? synonymRuleCount,

  /// Metadata that helps organize the Thesaurus you create.
  final Map<String, String>? tags,

  /// Number of unique terms in the Thesaurus file. For example, the synonyms `a,b,c` and `a=&gt;d`, the term count would be 4.
  final int? termCount,
  final String? thesaurusId,

  /// Date and time that the Thesaurus was last updated.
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
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'sourceS3Paths': ?switch (sourceS3Paths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetThesaurusSourceS3Path,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'synonymRuleCount': ?synonymRuleCount,
      'tags': ?tags,
      'termCount': ?termCount,
      'thesaurusId': ?thesaurusId,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      sourceS3Paths: pulumi.decodeOptional(
        map['sourceS3Paths'],
        (value) =>
            pulumi.decodeObjectList(value, GetThesaurusSourceS3Path.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      synonymRuleCount: pulumi.decodeOptional(
        map['synonymRuleCount'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      termCount: pulumi.decodeOptional(map['termCount'], pulumi.decodeInt),
      thesaurusId: pulumi.decodeOptional(
        map['thesaurusId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
