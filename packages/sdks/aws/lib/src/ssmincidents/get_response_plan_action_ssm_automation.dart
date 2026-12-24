// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_plan_action_ssm_automation_parameter.dart';

class const GetResponsePlanActionSsmAutomation({
  /// The automation document's name.
  required final pulumi.Input<String> documentName,

  /// The version of the automation document to use at runtime.
  required final pulumi.Input<String> documentVersion,

  /// The key-value pair used to resolve dynamic parameter values when processing a Systems Manager Automation runbook.
  required final pulumi.Input<Map<String, String>> dynamicParameters,

  /// The key-value pair parameters used when the automation document runs. The following values are supported:
  required final pulumi.Input<List<GetResponsePlanActionSsmAutomationParameter>>
  parameters,

  /// The ARN of the role that the automation document assumes when it runs commands.
  required final pulumi.Input<String> roleArn,

  /// The account that runs the automation document. This can be in either the management account or an application account.
  required final pulumi.Input<String> targetAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentName': documentName,
      'documentVersion': documentVersion,
      'dynamicParameters': dynamicParameters,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GetResponsePlanActionSsmAutomationParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponsePlanActionSsmAutomationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
      'targetAccount': targetAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentName: pulumi.decodeInput(
        map['documentName'],
        pulumi.decodeString,
      ),
      documentVersion: pulumi.decodeInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      dynamicParameters: pulumi.decodeInput(
        map['dynamicParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponsePlanActionSsmAutomationParameter.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      targetAccount: pulumi.decodeInput(
        map['targetAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
