// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_group_option.dart';

/// Input properties used for looking up and filtering OptionGroup resources.
class OptionGroupState {
  /// ARN of the DB option group.
  final pulumi.Input<String?>? arn;

  /// Name of the engine that this option group should be associated with.
  final pulumi.Input<String?>? engineName;

  /// Major version of the engine that this option group should be associated with.
  final pulumi.Input<String?>? majorEngineVersion;

  /// Name of the option group. If omitted, the provider will assign a random, unique name. Must be lowercase, to match as it is stored in AWS.
  final pulumi.Input<String?>? name;

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`. Must be lowercase, to match as it is stored in AWS.
  final pulumi.Input<String?>? namePrefix;

  /// Description of the option group. Defaults to "Managed by Pulumi".
  final pulumi.Input<String?>? optionGroupDescription;

  /// Options to apply. See `option` Block below for more details.
  final pulumi.Input<List<OptionGroupOption>?>? options;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// Set to true if you do not wish the option group to be deleted at destroy time, and instead just remove the option group from the Pulumi state.
  final pulumi.Input<bool?>? skipDestroy;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;

  /// Creates a new [OptionGroupState].
  /// [arn] ARN of the DB option group.
  /// [engineName] Name of the engine that this option group should be associated with.
  /// [majorEngineVersion] Major version of the engine that this option group should be associated with.
  /// [name] Name of the option group. If omitted, the provider will assign a random, unique name. Must be lowercase, to match as it is stored in AWS.
  /// [namePrefix] Creates a unique name beginning with the specified prefix. Conflicts with `name`. Must be lowercase, to match as it is stored in AWS.
  /// [optionGroupDescription] Description of the option group. Defaults to "Managed by Pulumi".
  /// [options] Options to apply. See `option` Block below for more details.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [skipDestroy] Set to true if you do not wish the option group to be deleted at destroy time, and instead just remove the option group from the Pulumi state.
  /// [tags] Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  new({
    this.arn,
    this.engineName,
    this.majorEngineVersion,
    this.name,
    this.namePrefix,
    pulumi.Input<String?>? optionGroupDescription,
    this.options,
    this.region,
    this.skipDestroy,
    this.tags,
    this.tagsAll,
  }) : optionGroupDescription =
           optionGroupDescription ??
           pulumi.Input.fromValue('Managed by Pulumi');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'engineName': ?engineName,
      'majorEngineVersion': ?majorEngineVersion,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'optionGroupDescription': ?optionGroupDescription,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptionGroupOption>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  OptionGroupOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      engineName: pulumi.decodeOptionalInput(
        map['engineName'],
        pulumi.decodeString,
      ),
      majorEngineVersion: pulumi.decodeOptionalInput(
        map['majorEngineVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      optionGroupDescription: pulumi.decodeOptionalInput(
        map['optionGroupDescription'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, OptionGroupOption.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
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
