// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_spec_clusterupgrade.dart';
import 'feature_spec_fleetobservability.dart';
import 'feature_spec_multiclusteringress.dart';
import 'feature_spec_rbacrolebindingactuation.dart';
import 'feature_spec_workloadidentity.dart';

class const FeatureSpec({
  /// Clusterupgrade feature spec.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecClusterupgrade?>? clusterupgrade,

  /// Fleet Observability feature spec.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecFleetobservability?>? fleetobservability,

  /// Multicluster Ingress-specific spec.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecMulticlusteringress?>? multiclusteringress,

  /// RBACRolebinding Actuation feature spec.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecRbacrolebindingactuation?>?
  rbacrolebindingactuation,

  /// Workload Identity feature spec.
  /// Structure is documented below.
  final pulumi.Input<FeatureSpecWorkloadidentity?>? workloadidentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterupgrade':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecClusterupgrade,
            Map<String, dynamic>
          >(clusterupgrade, (value) => value.toMap()),
      'fleetobservability':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecFleetobservability,
            Map<String, dynamic>
          >(fleetobservability, (value) => value.toMap()),
      'multiclusteringress':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecMulticlusteringress,
            Map<String, dynamic>
          >(multiclusteringress, (value) => value.toMap()),
      'rbacrolebindingactuation':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecRbacrolebindingactuation,
            Map<String, dynamic>
          >(rbacrolebindingactuation, (value) => value.toMap()),
      'workloadidentity':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecWorkloadidentity,
            Map<String, dynamic>
          >(workloadidentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterupgrade: pulumi.decodeOptionalObjectInput(
        map['clusterupgrade'],
        FeatureSpecClusterupgrade.fromMap,
      ),
      fleetobservability: pulumi.decodeOptionalObjectInput(
        map['fleetobservability'],
        FeatureSpecFleetobservability.fromMap,
      ),
      multiclusteringress: pulumi.decodeOptionalObjectInput(
        map['multiclusteringress'],
        FeatureSpecMulticlusteringress.fromMap,
      ),
      rbacrolebindingactuation: pulumi.decodeOptionalObjectInput(
        map['rbacrolebindingactuation'],
        FeatureSpecRbacrolebindingactuation.fromMap,
      ),
      workloadidentity: pulumi.decodeOptionalObjectInput(
        map['workloadidentity'],
        FeatureSpecWorkloadidentity.fromMap,
      ),
    );
  }
}
