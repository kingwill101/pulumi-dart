// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_tower_control_parameter.dart';

/// {@template pulumi_controltower_control_tower_control_control_tower_control_args_doc}
/// The set of arguments for ControlTowerControl.
/// {@endtemplate}
/// {@macro pulumi_controltower_control_tower_control_control_tower_control_args_doc}
class const ControlTowerControlArgs({
  /// The ARN of the control. Only Strongly recommended and Elective controls are permitted, with the exception of the Region deny guardrail.
  required final pulumi.Input<String> controlIdentifier,

  /// Parameter values which are specified to configure the control when you enable it. See Parameters for more details.
  final pulumi.Input<List<ControlTowerControlParameter>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the organizational unit.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> targetIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlIdentifier': controlIdentifier,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlTowerControlParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ControlTowerControlParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'targetIdentifier': targetIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlIdentifier: pulumi.decodeInput(
        map['controlIdentifier'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ControlTowerControlParameter.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetIdentifier: pulumi.decodeInput(
        map['targetIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
