// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quick_connect_quick_connect_config.dart';

/// Input properties used for looking up and filtering QuickConnect resources.
class const QuickConnectState({
  /// ARN of the Quick Connect.
  final pulumi.Input<String?>? arn,

  /// Specifies the description of the Quick Connect.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// Specifies the name of the Quick Connect.
  final pulumi.Input<String?>? name,

  /// A block that defines the configuration information for the Quick Connect: `quickConnectType` and one of `phoneConfig`, `queueConfig`, `userConfig` . The Quick Connect Config block is documented below.
  final pulumi.Input<QuickConnectQuickConnectConfig?>? quickConnectConfig,

  /// The identifier for the Quick Connect.
  final pulumi.Input<String?>? quickConnectId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the Quick Connect. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'instanceId': ?instanceId,
      'name': ?name,
      'quickConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            QuickConnectQuickConnectConfig,
            Map<String, dynamic>
          >(quickConnectConfig, (value) => value.toMap()),
      'quickConnectId': ?quickConnectId,
      'region': ?region,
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
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quickConnectConfig: pulumi.decodeOptionalObjectInput(
        map['quickConnectConfig'],
        QuickConnectQuickConnectConfig.fromMap,
      ),
      quickConnectId: pulumi.decodeOptionalInput(
        map['quickConnectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
