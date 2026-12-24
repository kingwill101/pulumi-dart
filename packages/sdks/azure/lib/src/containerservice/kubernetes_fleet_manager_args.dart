// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_fleet_manager_hub_profile.dart';

/// {@template pulumi_containerservice_kubernetes_fleet_manager_kubernetes_fleet_manager_args_doc}
/// The set of arguments for KubernetesFleetManager.
/// {@endtemplate}
/// {@macro pulumi_containerservice_kubernetes_fleet_manager_kubernetes_fleet_manager_args_doc}
class const KubernetesFleetManagerArgs({
  final pulumi.Input<KubernetesFleetManagerHubProfile?>? hubProfile,

  /// The Azure Region where the Kubernetes Fleet Manager should exist. Changing this forces a new Kubernetes Fleet Manager to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Kubernetes Fleet Manager. Changing this forces a new Kubernetes Fleet Manager to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group within which this Kubernetes Fleet Manager should exist. Changing this forces a new Kubernetes Fleet Manager to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Kubernetes Fleet Manager.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubProfile':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesFleetManagerHubProfile,
            Map<String, dynamic>
          >(hubProfile, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubProfile: pulumi.decodeOptionalObjectInput(
        map['hubProfile'],
        KubernetesFleetManagerHubProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
