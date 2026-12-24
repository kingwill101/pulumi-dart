// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blueprint_encryption_configuration.dart';

/// Input properties used for looking up and filtering Blueprint resources.
class const BlueprintState({
  /// ARN of the blueprint.
  final pulumi.Input<String?>? arn,

  /// Stage of the blueprint.
  final pulumi.Input<String?>? blueprintStage,

  /// Time the blueprint was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime,

  /// Encryption settings for the blueprint. See `encryptionConfiguration` below.
  final pulumi.Input<BlueprintEncryptionConfiguration?>?
  encryptionConfiguration,

  /// Time the blueprint was last modified, in RFC3339 format.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Name of the blueprint. Changing this value forces a new resource.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON schema of the blueprint, defining the fields to extract.
  final pulumi.Input<String?>? schema,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Modality of the blueprint. Valid values: `DOCUMENT`, `IMAGE`, `AUDIO`, `VIDEO`. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'blueprintStage': ?blueprintStage,
      'creationTime': ?creationTime,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BlueprintEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'region': ?region,
      'schema': ?schema,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      blueprintStage: pulumi.decodeOptionalInput(
        map['blueprintStage'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        BlueprintEncryptionConfiguration.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
