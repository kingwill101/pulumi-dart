// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_action.dart';
import 'lifecycle_policy_policy_details_event_source.dart';
import 'lifecycle_policy_policy_details_exclusions.dart';
import 'lifecycle_policy_policy_details_parameters.dart';
import 'lifecycle_policy_policy_details_schedule.dart';

class const LifecyclePolicyPolicyDetails({
  /// The actions to be performed when the event-based policy is triggered. You can specify only one action per policy. This parameter is required for event-based policies only. If you are creating a snapshot or AMI policy, omit this parameter. See the `action` configuration block.
  final pulumi.Input<LifecyclePolicyPolicyDetailsAction?>? action,
  final pulumi.Input<bool?>? copyTags,

  /// How often the policy should run and create snapshots or AMIs. valid values range from `1` to `7`. Default value is `1`.
  final pulumi.Input<int?>? createInterval,

  /// The event that triggers the event-based policy. This parameter is required for event-based policies only. If you are creating a snapshot or AMI policy, omit this parameter. See the `eventSource` configuration block.
  final pulumi.Input<LifecyclePolicyPolicyDetailsEventSource?>? eventSource,

  /// Specifies exclusion parameters for volumes or instances for which you do not want to create snapshots or AMIs.  See the `exclusions` configuration block.
  final pulumi.Input<LifecyclePolicyPolicyDetailsExclusions?>? exclusions,

  /// snapshot or AMI retention behavior for the policy if the source volume or instance is deleted, or if the policy enters the error, disabled, or deleted state. Default value is `false`.
  final pulumi.Input<bool?>? extendDeletion,
  final pulumi.Input<LifecyclePolicyPolicyDetailsParameters?>? parameters,

  /// Type of policy to create. `SIMPLIFIED` To create a default policy. `STANDARD` To create a custom policy.
  final pulumi.Input<String?>? policyLanguage,

  /// The valid target resource types and actions a policy can manage. Specify `EBS_SNAPSHOT_MANAGEMENT` to create a lifecycle policy that manages the lifecycle of Amazon EBS snapshots. Specify `IMAGE_MANAGEMENT` to create a lifecycle policy that manages the lifecycle of EBS-backed AMIs. Specify `EVENT_BASED_POLICY` to create an event-based policy that performs specific actions when a defined event occurs in your AWS account. Default value is `EBS_SNAPSHOT_MANAGEMENT`.
  final pulumi.Input<String?>? policyType,

  /// The location of the resources to backup. If the source resources are located in an AWS Region, specify `CLOUD`. If the source resources are located on an Outpost in your account, specify `OUTPOST`. If the source resources are located in a Local Zone, specify `LOCAL_ZONE`. Valid values are `CLOUD`, `LOCAL_ZONE`, and `OUTPOST`.
  final pulumi.Input<String?>? resourceLocations,

  /// Type of default policy to create. Valid values are `VOLUME` and `INSTANCE`.
  final pulumi.Input<String?>? resourceType,

  /// A list of resource types that should be targeted by the lifecycle policy. Valid values are `VOLUME` and `INSTANCE`.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// Specifies how long the policy should retain snapshots or AMIs before deleting them. valid values range from `2` to `14`. Default value is `7`.
  final pulumi.Input<int?>? retainInterval,

  /// See the `schedule` configuration block.
  final pulumi.Input<List<LifecyclePolicyPolicyDetailsSchedule>?>? schedules,

  /// A map of tag keys and their values. Any resources that match the `resourceTypes` and are tagged with _any_ of these tags will be targeted. Required when `policyType` is `EBS_SNAPSHOT_MANAGEMENT` or `IMAGE_MANAGEMENT`. Must not be specified when `policyType` is `EVENT_BASED_POLICY`.
  ///
  /// &gt; Note: You cannot have overlapping lifecycle policies that share the same `targetTags`. Pulumi is unable to detect this at plan time but it will fail during apply.
  final pulumi.Input<Map<String, String>?>? targetTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'copyTags': ?copyTags,
      'createInterval': ?createInterval,
      'eventSource':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsEventSource,
            Map<String, dynamic>
          >(eventSource, (value) => value.toMap()),
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsExclusions,
            Map<String, dynamic>
          >(exclusions, (value) => value.toMap()),
      'extendDeletion': ?extendDeletion,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'policyLanguage': ?policyLanguage,
      'policyType': ?policyType,
      'resourceLocations': ?resourceLocations,
      'resourceType': ?resourceType,
      'resourceTypes': ?resourceTypes,
      'retainInterval': ?retainInterval,
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LifecyclePolicyPolicyDetailsSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyPolicyDetailsSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetTags': ?targetTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        LifecyclePolicyPolicyDetailsAction.fromMap,
      ),
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      createInterval: pulumi.decodeOptionalInput(
        map['createInterval'],
        pulumi.decodeInt,
      ),
      eventSource: pulumi.decodeOptionalObjectInput(
        map['eventSource'],
        LifecyclePolicyPolicyDetailsEventSource.fromMap,
      ),
      exclusions: pulumi.decodeOptionalObjectInput(
        map['exclusions'],
        LifecyclePolicyPolicyDetailsExclusions.fromMap,
      ),
      extendDeletion: pulumi.decodeOptionalInput(
        map['extendDeletion'],
        pulumi.decodeBool,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        LifecyclePolicyPolicyDetailsParameters.fromMap,
      ),
      policyLanguage: pulumi.decodeOptionalInput(
        map['policyLanguage'],
        pulumi.decodeString,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
      ),
      resourceLocations: pulumi.decodeOptionalInput(
        map['resourceLocations'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retainInterval: pulumi.decodeOptionalInput(
        map['retainInterval'],
        pulumi.decodeInt,
      ),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          LifecyclePolicyPolicyDetailsSchedule.fromMap,
        ),
      ),
      targetTags: pulumi.decodeOptionalInput(
        map['targetTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
