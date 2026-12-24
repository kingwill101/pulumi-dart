// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaler_status_details_response.dart';
import 'autoscaling_policy_response.dart';

/// Result data returned by getRegionAutoscaler.
class const GetRegionAutoscalerResult({
  /// The configuration parameters for the autoscaling algorithm. You can define one or more signals for an autoscaler: cpuUtilization, customMetricUtilizations, and loadBalancingUtilization. If none of these are specified, the default will be to autoscale based on cpuUtilization to 0.6 or 60%.
  final AutoscalingPolicyResponse? autoscalingPolicy,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Type of the resource. Always compute#autoscaler for autoscalers.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Target recommended MIG size (number of instances) computed by autoscaler. Autoscaler calculates the recommended MIG size even when the autoscaling policy mode is different from ON. This field is empty when autoscaler is not connected to an existing managed instance group or autoscaler did not generate its prediction.
  final int? recommendedSize,

  /// URL of the region where the instance group resides (for autoscalers living in regional scope).
  final String? region,

  /// Status information of existing scaling schedules.
  final Map<String, String>? scalingScheduleStatus,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// The status of the autoscaler configuration. Current set of possible values: - PENDING: Autoscaler backend hasn't read new/updated configuration. - DELETING: Configuration is being deleted. - ACTIVE: Configuration is acknowledged to be effective. Some warnings might be present in the statusDetails field. - ERROR: Configuration has errors. Actionable for users. Details are present in the statusDetails field. New values might be added in the future.
  final String? status,

  /// Human-readable details about the current state of the autoscaler. Read the documentation for Commonly returned status messages for examples of status messages you might encounter.
  final List<AutoscalerStatusDetailsResponse>? statusDetails,

  /// URL of the managed instance group that this autoscaler will scale. This field is required when creating an autoscaler.
  final String? target,

  /// URL of the zone where the instance group resides (for autoscalers living in zonal scope).
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingPolicy': ?autoscalingPolicy?.toMap(),
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'kind': ?kind,
      'name': ?name,
      'recommendedSize': ?recommendedSize,
      'region': ?region,
      'scalingScheduleStatus': ?scalingScheduleStatus,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'status': ?status,
      'statusDetails': ?switch (statusDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AutoscalerStatusDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'target': ?target,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingPolicy: pulumi.decodeNullableObject(
        map['autoscalingPolicy'],
        AutoscalingPolicyResponse.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recommendedSize: pulumi.decodeOptional(
        map['recommendedSize'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scalingScheduleStatus: pulumi.decodeOptional(
        map['scalingScheduleStatus'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeOptional(
        map['statusDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoscalerStatusDetailsResponse.fromMap,
        ),
      ),
      target: pulumi.decodeOptional(map['target'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
