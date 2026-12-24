// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_faq_s3_path.dart';

/// Result data returned by getFaq.
class const GetFaqResult({
  /// ARN of the FAQ.
  final String? arn,

  /// Unix datetime that the faq was created.
  final String? createdAt,

  /// Description of the FAQ.
  final String? description,

  /// When the `status` field value is `FAILED`, this contains a message that explains why.
  final String? errorMessage,
  final String? faqId,

  /// File format used by the input files for the FAQ. Valid Values are `CSV`, `CSV_WITH_HEADER`, `JSON`.
  final String? fileFormat,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? indexId,

  /// Code for a language. This shows a supported language for the FAQ document. For more information on supported languages, including their codes, see [Adding documents in languages other than English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
  final String? languageCode,

  /// Name of the FAQ.
  final String? name,
  final String? region,

  /// ARN of a role with permission to access the S3 bucket that contains the FAQs. For more information, see [IAM Roles for Amazon Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
  final String? roleArn,

  /// S3 location of the FAQ input data. Detailed below.
  final List<GetFaqS3Path>? s3Paths,

  /// Status of the FAQ. It is ready to use when the status is ACTIVE.
  final String? status,

  /// Metadata that helps organize the FAQs you create.
  final Map<String, String>? tags,

  /// Date and time that the FAQ was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'description': ?description,
      'errorMessage': ?errorMessage,
      'faqId': ?faqId,
      'fileFormat': ?fileFormat,
      'id': ?id,
      'indexId': ?indexId,
      'languageCode': ?languageCode,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      's3Paths': ?switch (s3Paths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFaqS3Path, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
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
      faqId: pulumi.decodeOptional(map['faqId'], pulumi.decodeString),
      fileFormat: pulumi.decodeOptional(map['fileFormat'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexId: pulumi.decodeOptional(map['indexId'], pulumi.decodeString),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      s3Paths: pulumi.decodeOptional(
        map['s3Paths'],
        (value) => pulumi.decodeObjectList(value, GetFaqS3Path.fromMap),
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
