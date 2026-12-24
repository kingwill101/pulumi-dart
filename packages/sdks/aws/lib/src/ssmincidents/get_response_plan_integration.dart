// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_plan_integration_pagerduty.dart';

class const GetResponsePlanIntegration({
  /// Details about the PagerDuty configuration for a response plan. The following values are supported:
  required final pulumi.Input<List<GetResponsePlanIntegrationPagerduty>>
  pagerduties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pagerduties':
          pulumi.Input.mapInputValue<
            List<GetResponsePlanIntegrationPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponsePlanIntegrationPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pagerduties: pulumi.decodeInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponsePlanIntegrationPagerduty.fromMap,
        ),
      ),
    );
  }
}
