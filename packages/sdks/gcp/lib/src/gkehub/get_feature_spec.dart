// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_spec_clusterupgrade.dart';
import 'get_feature_spec_fleetobservability.dart';
import 'get_feature_spec_multiclusteringress.dart';
import 'get_feature_spec_rbacrolebindingactuation.dart';
import 'get_feature_spec_workloadidentity.dart';

class const GetFeatureSpec({
  /// Clusterupgrade feature spec.
  required final pulumi.Input<List<GetFeatureSpecClusterupgrade>>
  clusterupgrades,

  /// Fleet Observability feature spec.
  required final pulumi.Input<List<GetFeatureSpecFleetobservability>>
  fleetobservabilities,

  /// Multicluster Ingress-specific spec.
  required final pulumi.Input<List<GetFeatureSpecMulticlusteringress>>
  multiclusteringresses,

  /// RBACRolebinding Actuation feature spec.
  required final pulumi.Input<List<GetFeatureSpecRbacrolebindingactuation>>
  rbacrolebindingactuations,

  /// Workload Identity feature spec.
  required final pulumi.Input<List<GetFeatureSpecWorkloadidentity>>
  workloadidentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterupgrades':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecClusterupgrade>,
            List<Map<String, dynamic>>
          >(
            clusterupgrades,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecClusterupgrade,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fleetobservabilities':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecFleetobservability>,
            List<Map<String, dynamic>>
          >(
            fleetobservabilities,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecFleetobservability,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiclusteringresses':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecMulticlusteringress>,
            List<Map<String, dynamic>>
          >(
            multiclusteringresses,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecMulticlusteringress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rbacrolebindingactuations':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecRbacrolebindingactuation>,
            List<Map<String, dynamic>>
          >(
            rbacrolebindingactuations,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecRbacrolebindingactuation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadidentities':
          pulumi.Input.mapInputValue<
            List<GetFeatureSpecWorkloadidentity>,
            List<Map<String, dynamic>>
          >(
            workloadidentities,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureSpecWorkloadidentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterupgrades: pulumi.decodeInput(
        map['clusterupgrades'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecClusterupgrade.fromMap,
        ),
      ),
      fleetobservabilities: pulumi.decodeInput(
        map['fleetobservabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecFleetobservability.fromMap,
        ),
      ),
      multiclusteringresses: pulumi.decodeInput(
        map['multiclusteringresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecMulticlusteringress.fromMap,
        ),
      ),
      rbacrolebindingactuations: pulumi.decodeInput(
        map['rbacrolebindingactuations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecRbacrolebindingactuation.fromMap,
        ),
      ),
      workloadidentities: pulumi.decodeInput(
        map['workloadidentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureSpecWorkloadidentity.fromMap,
        ),
      ),
    );
  }
}
