// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_plan_action_ssm_automation_parameter.dart';

class const ResponsePlanActionSsmAutomation({
  /// The automation document's name.
  required final pulumi.Input<String> documentName,

  /// The version of the automation document to use at runtime.
  final pulumi.Input<String?>? documentVersion,

  /// The key-value pair to resolve dynamic parameter values when processing a Systems Manager Automation runbook.
  final pulumi.Input<Map<String, String>?>? dynamicParameters,

  /// The key-value pair parameters to use when the automation document runs. The following values are supported:
  final pulumi.Input<List<ResponsePlanActionSsmAutomationParameter>?>?
  parameters,

  /// The ARN of the role that the automation document assumes when it runs commands.
  required final pulumi.Input<String> roleArn,

  /// The account that the automation document runs in. This can be in either the management account or an application account.
  final pulumi.Input<String?>? targetAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentName': documentName,
      'documentVersion': ?documentVersion,
      'dynamicParameters': ?dynamicParameters,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponsePlanActionSsmAutomationParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ResponsePlanActionSsmAutomationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
      'targetAccount': ?targetAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentName: pulumi.decodeInput(
        map['documentName'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeOptionalInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      dynamicParameters: pulumi.decodeOptionalInput(
        map['dynamicParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePlanActionSsmAutomationParameter.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      targetAccount: pulumi.decodeOptionalInput(
        map['targetAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
