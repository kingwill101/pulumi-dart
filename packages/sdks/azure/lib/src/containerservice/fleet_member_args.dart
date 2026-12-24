// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_fleet_member_fleet_member_args_doc}
/// The set of arguments for FleetMember.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_member_fleet_member_args_doc}
class const FleetMemberArgs({
  /// The group this member belongs to for multi-cluster update management.
  final pulumi.Input<String?>? group,

  /// The ARM resource ID of the cluster that joins the Fleet. Changing this forces a new Kubernetes Fleet Member to be created.
  required final pulumi.Input<String> kubernetesClusterId,

  /// Specifies the Kubernetes Fleet Id within which this Kubernetes Fleet Member should exist. Changing this forces a new Kubernetes Fleet Member to be created.
  required final pulumi.Input<String> kubernetesFleetId,

  /// Specifies the name of this Kubernetes Fleet Member. Changing this forces a new Kubernetes Fleet Member to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'kubernetesClusterId': kubernetesClusterId,
      'kubernetesFleetId': kubernetesFleetId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      kubernetesClusterId: pulumi.decodeInput(
        map['kubernetesClusterId'],
        pulumi.decodeString,
      ),
      kubernetesFleetId: pulumi.decodeInput(
        map['kubernetesFleetId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
