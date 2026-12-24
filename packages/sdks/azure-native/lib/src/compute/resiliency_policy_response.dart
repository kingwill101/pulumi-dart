// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_zone_rebalancing_policy_response.dart';
import 'resilient_vmcreation_policy_response.dart';
import 'resilient_vmdeletion_policy_response.dart';

/// Describes an resiliency policy - AutomaticZoneRebalancingPolicy, ResilientVMCreationPolicy, ResilientVMDeletionPolicy and OperationRecoverySettings (version &gt; 2025-11-01).
class const ResiliencyPolicyResponse({
  /// The configuration parameters used while performing automatic AZ balancing.
  final pulumi.Input<AutomaticZoneRebalancingPolicyResponse?>?
  automaticZoneRebalancingPolicy,

  /// The configuration parameters used while performing resilient VM creation.
  final pulumi.Input<ResilientVMCreationPolicyResponse?>?
  resilientVMCreationPolicy,

  /// The configuration parameters used while performing resilient VM deletion.
  final pulumi.Input<ResilientVMDeletionPolicyResponse?>?
  resilientVMDeletionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticZoneRebalancingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticZoneRebalancingPolicyResponse,
            Map<String, dynamic>
          >(automaticZoneRebalancingPolicy, (value) => value.toMap()),
      'resilientVMCreationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResilientVMCreationPolicyResponse,
            Map<String, dynamic>
          >(resilientVMCreationPolicy, (value) => value.toMap()),
      'resilientVMDeletionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResilientVMDeletionPolicyResponse,
            Map<String, dynamic>
          >(resilientVMDeletionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticZoneRebalancingPolicy: pulumi.decodeOptionalObjectInput(
        map['automaticZoneRebalancingPolicy'],
        AutomaticZoneRebalancingPolicyResponse.fromMap,
      ),
      resilientVMCreationPolicy: pulumi.decodeOptionalObjectInput(
        map['resilientVMCreationPolicy'],
        ResilientVMCreationPolicyResponse.fromMap,
      ),
      resilientVMDeletionPolicy: pulumi.decodeOptionalObjectInput(
        map['resilientVMDeletionPolicy'],
        ResilientVMDeletionPolicyResponse.fromMap,
      ),
    );
  }
}
