// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sole_tenancy_preferences_commitment_plan_migrationcenter_v1alpha1.dart';
import 'sole_tenancy_preferences_host_maintenance_policy_migrationcenter_v1alpha1.dart';
import 'sole_tenant_node_type_migrationcenter_v1alpha1.dart';

/// Preferences concerning Sole Tenancy nodes and VMs.
class const SoleTenancyPreferencesMigrationcenterV1alpha1({
  /// Commitment plan to consider when calculating costs for virtual machine insights and recommendations. If you are unsure which value to set, a 3 year commitment plan is often a good value to start with.
  final pulumi.Input<
    SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1?
  >?
  commitmentPlan,

  /// CPU overcommit ratio. Acceptable values are between 1.0 and 2.0 inclusive.
  final pulumi.Input<double?>? cpuOvercommitRatio,

  /// Sole Tenancy nodes maintenance policy.
  final pulumi.Input<
    SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1?
  >?
  hostMaintenancePolicy,

  /// A list of sole tenant node types. An empty list means that all possible node types will be considered.
  final pulumi.Input<List<SoleTenantNodeTypeMigrationcenterV1alpha1>?>?
  nodeTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlan':
          ?pulumi.Input.mapOptionalInputValue<
            SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1,
            String
          >(commitmentPlan, (value) => value.wireValue),
      'cpuOvercommitRatio': ?cpuOvercommitRatio,
      'hostMaintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1,
            String
          >(hostMaintenancePolicy, (value) => value.wireValue),
      'nodeTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SoleTenantNodeTypeMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            nodeTypes,
            (value) =>
                pulumi.Input.encodeList<
                  SoleTenantNodeTypeMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlan: pulumi.decodeEnumOptionalInput(
        map['commitmentPlan'],
        SoleTenancyPreferencesCommitmentPlanMigrationcenterV1alpha1.fromValue,
      ),
      cpuOvercommitRatio: pulumi.decodeOptionalInput(
        map['cpuOvercommitRatio'],
        pulumi.decodeNumber,
      ),
      hostMaintenancePolicy: pulumi.decodeEnumOptionalInput(
        map['hostMaintenancePolicy'],
        SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1
            .fromValue,
      ),
      nodeTypes: pulumi.decodeOptionalInput(
        map['nodeTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          SoleTenantNodeTypeMigrationcenterV1alpha1.fromMap,
        ),
      ),
    );
  }
}
