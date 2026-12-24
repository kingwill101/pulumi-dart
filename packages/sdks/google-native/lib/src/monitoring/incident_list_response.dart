// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitored_resource_response.dart';

/// A widget that displays a list of incidents
class const IncidentListResponse({
  /// Optional. The monitored resource for which incidents are listed. The resource doesn't need to be fully specified. That is, you can specify the resource type but not the values of the resource labels. The resource type and labels are used for filtering.
  required final pulumi.Input<List<MonitoredResourceResponse>>
  monitoredResources,

  /// Optional. A list of alert policy names to filter the incident list by. Don't include the project ID prefix in the policy name. For example, use alertPolicies/utilization.
  required final pulumi.Input<List<String>> policyNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoredResources':
          pulumi.Input.mapInputValue<
            List<MonitoredResourceResponse>,
            List<Map<String, dynamic>>
          >(
            monitoredResources,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoredResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyNames': policyNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoredResources: pulumi.decodeInput(
        map['monitoredResources'],
        (value) =>
            pulumi.decodeObjectList(value, MonitoredResourceResponse.fromMap),
      ),
      policyNames: pulumi.decodeInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
