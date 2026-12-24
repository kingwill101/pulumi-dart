// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_access_control_trigger_open_authentication_policy.dart';

class const WorkflowAccessControlTrigger({
  /// A list of the allowed caller IP address ranges.
  final pulumi.Input<List<String>?>? allowedCallerIpAddressRanges,

  /// A `openAuthenticationPolicy` block as defined below.
  final pulumi.Input<
    List<WorkflowAccessControlTriggerOpenAuthenticationPolicy>?
  >?
  openAuthenticationPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedCallerIpAddressRanges': ?allowedCallerIpAddressRanges,
      'openAuthenticationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkflowAccessControlTriggerOpenAuthenticationPolicy>,
            List<Map<String, dynamic>>
          >(
            openAuthenticationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowAccessControlTriggerOpenAuthenticationPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedCallerIpAddressRanges: pulumi.decodeOptionalInput(
        map['allowedCallerIpAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      openAuthenticationPolicies: pulumi.decodeOptionalInput(
        map['openAuthenticationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowAccessControlTriggerOpenAuthenticationPolicy.fromMap,
        ),
      ),
    );
  }
}
