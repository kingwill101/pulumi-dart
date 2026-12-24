// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ConfigurationOptionSetting
class const ConfigurationOptionSettingResponse({
  /// A unique namespace that identifies the option's associated AWS resource.
  final pulumi.Input<String?>? namespace,

  /// The name of the configuration option.
  final pulumi.Input<String?>? optionName,

  /// A unique resource name for the option setting. Use it for a time–based scaling configuration option.
  final pulumi.Input<String?>? resourceName,

  /// The current value for the configuration option.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespace': ?namespace,
      'optionName': ?optionName,
      'resourceName': ?resourceName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      optionName: pulumi.decodeOptionalInput(
        map['optionName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
