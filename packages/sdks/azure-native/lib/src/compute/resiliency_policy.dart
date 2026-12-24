// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_zone_rebalancing_policy.dart';
import 'resilient_vmcreation_policy.dart';
import 'resilient_vmdeletion_policy.dart';

/// Describes an resiliency policy - AutomaticZoneRebalancingPolicy, ResilientVMCreationPolicy, ResilientVMDeletionPolicy and OperationRecoverySettings (version &gt; 2025-11-01).
class const ResiliencyPolicy({
  /// The configuration parameters used while performing automatic AZ balancing.
  final pulumi.Input<AutomaticZoneRebalancingPolicy?>?
  automaticZoneRebalancingPolicy,

  /// The configuration parameters used while performing resilient VM creation.
  final pulumi.Input<ResilientVMCreationPolicy?>? resilientVMCreationPolicy,

  /// The configuration parameters used while performing resilient VM deletion.
  final pulumi.Input<ResilientVMDeletionPolicy?>? resilientVMDeletionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticZoneRebalancingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticZoneRebalancingPolicy,
            Map<String, dynamic>
          >(automaticZoneRebalancingPolicy, (value) => value.toMap()),
      'resilientVMCreationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResilientVMCreationPolicy,
            Map<String, dynamic>
          >(resilientVMCreationPolicy, (value) => value.toMap()),
      'resilientVMDeletionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResilientVMDeletionPolicy,
            Map<String, dynamic>
          >(resilientVMDeletionPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticZoneRebalancingPolicy: pulumi.decodeOptionalObjectInput(
        map['automaticZoneRebalancingPolicy'],
        AutomaticZoneRebalancingPolicy.fromMap,
      ),
      resilientVMCreationPolicy: pulumi.decodeOptionalObjectInput(
        map['resilientVMCreationPolicy'],
        ResilientVMCreationPolicy.fromMap,
      ),
      resilientVMDeletionPolicy: pulumi.decodeOptionalObjectInput(
        map['resilientVMDeletionPolicy'],
        ResilientVMDeletionPolicy.fromMap,
      ),
    );
  }
}
