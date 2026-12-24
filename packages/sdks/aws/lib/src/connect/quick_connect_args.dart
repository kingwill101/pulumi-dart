// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'quick_connect_quick_connect_config.dart';

/// {@template pulumi_connect_quick_connect_quick_connect_args_doc}
/// The set of arguments for QuickConnect.
/// {@endtemplate}
/// {@macro pulumi_connect_quick_connect_quick_connect_args_doc}
class const QuickConnectArgs({
  /// Specifies the description of the Quick Connect.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  required final pulumi.Input<String> instanceId,

  /// Specifies the name of the Quick Connect.
  final pulumi.Input<String?>? name,

  /// A block that defines the configuration information for the Quick Connect: `quickConnectType` and one of `phoneConfig`, `queueConfig`, `userConfig` . The Quick Connect Config block is documented below.
  required final pulumi.Input<QuickConnectQuickConnectConfig>
  quickConnectConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the Quick Connect. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'instanceId': instanceId,
      'name': ?name,
      'quickConnectConfig':
          pulumi.Input.mapInputValue<
            QuickConnectQuickConnectConfig,
            Map<String, dynamic>
          >(quickConnectConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quickConnectConfig: pulumi.decodeObjectInput(
        map['quickConnectConfig'],
        QuickConnectQuickConnectConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
