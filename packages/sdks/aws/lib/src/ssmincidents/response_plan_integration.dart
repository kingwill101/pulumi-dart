// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_plan_integration_pagerduty.dart';

class const ResponsePlanIntegration({
  /// Details about the PagerDuty configuration for a response plan. The following values are supported:
  final pulumi.Input<List<ResponsePlanIntegrationPagerduty>?>? pagerduties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pagerduties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponsePlanIntegrationPagerduty>,
            List<Map<String, dynamic>>
          >(
            pagerduties,
            (value) =>
                pulumi.Input.encodeList<
                  ResponsePlanIntegrationPagerduty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pagerduties: pulumi.decodeOptionalInput(
        map['pagerduties'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePlanIntegrationPagerduty.fromMap,
        ),
      ),
    );
  }
}
