// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Schema resources.
class const SchemaState({
  /// ARN of the discoverer.
  final pulumi.Input<String?>? arn,

  /// The schema specification. Must be a valid Open API 3.0 spec.
  final pulumi.Input<String?>? content,

  /// The description of the schema. Maximum of 256 characters.
  final pulumi.Input<String?>? description,

  /// The last modified date of the schema.
  final pulumi.Input<String?>? lastModified,

  /// The name of the schema. Maximum of 385 characters consisting of lower case letters, upper case letters, ., -, _, @.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the registry in which this schema belongs.
  final pulumi.Input<String?>? registryName,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The type of the schema. Valid values: `OpenApi3` or `JSONSchemaDraft4`.
  final pulumi.Input<String?>? type,

  /// The version of the schema.
  final pulumi.Input<String?>? version,

  /// The created date of the version of the schema.
  final pulumi.Input<String?>? versionCreatedDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'content': ?content,
      'description': ?description,
      'lastModified': ?lastModified,
      'name': ?name,
      'region': ?region,
      'registryName': ?registryName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'version': ?version,
      'versionCreatedDate': ?versionCreatedDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registryName: pulumi.decodeOptionalInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionCreatedDate: pulumi.decodeOptionalInput(
        map['versionCreatedDate'],
        pulumi.decodeString,
      ),
    );
  }
}
