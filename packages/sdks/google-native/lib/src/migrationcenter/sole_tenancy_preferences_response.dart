// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sole_tenant_node_type_response.dart';

/// Preferences concerning Sole Tenancy nodes and VMs.
class const SoleTenancyPreferencesResponse({
  /// Commitment plan to consider when calculating costs for virtual machine insights and recommendations. If you are unsure which value to set, a 3 year commitment plan is often a good value to start with.
  required final pulumi.Input<String> commitmentPlan,

  /// CPU overcommit ratio. Acceptable values are between 1.0 and 2.0 inclusive.
  required final pulumi.Input<double> cpuOvercommitRatio,

  /// Sole Tenancy nodes maintenance policy.
  required final pulumi.Input<String> hostMaintenancePolicy,

  /// A list of sole tenant node types. An empty list means that all possible node types will be considered.
  required final pulumi.Input<List<SoleTenantNodeTypeResponse>> nodeTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlan': commitmentPlan,
      'cpuOvercommitRatio': cpuOvercommitRatio,
      'hostMaintenancePolicy': hostMaintenancePolicy,
      'nodeTypes':
          pulumi.Input.mapInputValue<
            List<SoleTenantNodeTypeResponse>,
            List<Map<String, dynamic>>
          >(
            nodeTypes,
            (value) =>
                pulumi.Input.encodeList<
                  SoleTenantNodeTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlan: pulumi.decodeInput(
        map['commitmentPlan'],
        pulumi.decodeString,
      ),
      cpuOvercommitRatio: pulumi.decodeInput(
        map['cpuOvercommitRatio'],
        pulumi.decodeNumber,
      ),
      hostMaintenancePolicy: pulumi.decodeInput(
        map['hostMaintenancePolicy'],
        pulumi.decodeString,
      ),
      nodeTypes: pulumi.decodeInput(
        map['nodeTypes'],
        (value) =>
            pulumi.decodeObjectList(value, SoleTenantNodeTypeResponse.fromMap),
      ),
    );
  }
}
