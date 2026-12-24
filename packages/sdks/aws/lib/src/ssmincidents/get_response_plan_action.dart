// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_plan_action_ssm_automation.dart';

class const GetResponsePlanAction({
  /// The Systems Manager automation document to start as the runbook at the beginning of the incident. The following values are supported:
  required final pulumi.Input<List<GetResponsePlanActionSsmAutomation>>
  ssmAutomations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ssmAutomations':
          pulumi.Input.mapInputValue<
            List<GetResponsePlanActionSsmAutomation>,
            List<Map<String, dynamic>>
          >(
            ssmAutomations,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponsePlanActionSsmAutomation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssmAutomations: pulumi.decodeInput(
        map['ssmAutomations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponsePlanActionSsmAutomation.fromMap,
        ),
      ),
    );
  }
}
