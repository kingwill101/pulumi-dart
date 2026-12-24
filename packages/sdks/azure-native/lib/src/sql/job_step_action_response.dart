// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to be executed by a job step.
class JobStepActionResponse {
  /// The source of the action to execute.
  final pulumi.Input<String?>? source;

  /// Type of action being executed by the job step.
  final pulumi.Input<String?>? type;

  /// The action value, for example the text of the T-SQL script to execute.
  final pulumi.Input<String> value;

  /// Creates a new [JobStepActionResponse].
  /// [source] The source of the action to execute.
  /// [type] Type of action being executed by the job step.
  /// [value] The action value, for example the text of the T-SQL script to execute.
  new({
    pulumi.Input<String?>? source,
    pulumi.Input<String?>? type,
    required this.value,
  }) : source = source ?? pulumi.Input.fromValue('Inline'),
       type = type ?? pulumi.Input.fromValue('TSql');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': ?source, 'type': ?type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
