// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thesaurus_source_s3_path.dart';

/// {@template pulumi_kendra_thesaurus_thesaurus_args_doc}
/// The set of arguments for Thesaurus.
/// {@endtemplate}
/// {@macro pulumi_kendra_thesaurus_thesaurus_args_doc}
class const ThesaurusArgs({
  /// Description for a thesaurus.
  final pulumi.Input<String?>? description,

  /// Identifier of the index for a thesaurus.
  required final pulumi.Input<String> indexId,

  /// Name for the thesaurus.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM (Identity and Access Management) role used to access the thesaurus file in S3.
  required final pulumi.Input<String> roleArn,

  /// S3 path where your thesaurus file sits in S3. Detailed below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<ThesaurusSourceS3Path> sourceS3Path,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'indexId': indexId,
      'name': ?name,
      'region': ?region,
      'roleArn': roleArn,
      'sourceS3Path':
          pulumi.Input.mapInputValue<
            ThesaurusSourceS3Path,
            Map<String, dynamic>
          >(sourceS3Path, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      sourceS3Path: pulumi.decodeObjectInput(
        map['sourceS3Path'],
        ThesaurusSourceS3Path.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
