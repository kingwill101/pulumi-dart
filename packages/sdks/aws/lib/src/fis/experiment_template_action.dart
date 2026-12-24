// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experiment_template_action_parameter.dart';
import 'experiment_template_action_target.dart';

class const ExperimentTemplateAction({
  /// ID of the action. To find out what actions are supported see [AWS FIS actions reference](https://docs.aws.amazon.com/fis/latest/userguide/fis-actions-reference.html).
  required final pulumi.Input<String> actionId,

  /// Description of the action.
  final pulumi.Input<String?>? description,

  /// Friendly name of the action.
  required final pulumi.Input<String> name,

  /// Parameter(s) for the action, if applicable. See below.
  final pulumi.Input<List<ExperimentTemplateActionParameter>?>? parameters,

  /// Set of action names that must complete before this action can be executed.
  final pulumi.Input<List<String>?>? startAfters,

  /// Action's target, if applicable. See below.
  final pulumi.Input<ExperimentTemplateActionTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionId': actionId,
      'description': ?description,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperimentTemplateActionParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ExperimentTemplateActionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startAfters': ?startAfters,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            ExperimentTemplateActionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionId: pulumi.decodeInput(map['actionId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ExperimentTemplateActionParameter.fromMap,
        ),
      ),
      startAfters: pulumi.decodeOptionalInput(
        map['startAfters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        ExperimentTemplateActionTarget.fromMap,
      ),
    );
  }
}
