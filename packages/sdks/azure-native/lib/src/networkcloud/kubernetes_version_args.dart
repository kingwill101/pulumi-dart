// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_common_types_extended_location.dart';

/// {@template pulumi_networkcloud_kubernetes_version_args_doc}
/// The set of arguments for KubernetesVersion.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_kubernetes_version_args_doc}
class const KubernetesVersionArgs({
  /// The extended location of the resource. This property is required when creating the resource.
  required final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation>
  extendedLocation,

  /// The name of the Kubernetes version resource.
  final pulumi.Input<String?>? kubernetesVersionName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          pulumi.Input.mapInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'kubernetesVersionName': ?kubernetesVersionName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      kubernetesVersionName: pulumi.decodeOptionalInput(
        map['kubernetesVersionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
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
