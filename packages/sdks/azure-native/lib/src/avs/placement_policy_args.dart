import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_host_placement_policy_properties.dart';
import 'vm_vm_placement_policy_properties.dart';

/// {@template pulumi_avs_placement_policy_args_doc}
/// The set of arguments for PlacementPolicy.
/// {@endtemplate}
/// {@macro pulumi_avs_placement_policy_args_doc}
class const PlacementPolicyArgs({
  /// Name of the cluster
  required final pulumi.Input<String> clusterName,

  /// Name of the placement policy.
  final pulumi.Input<String?>? placementPolicyName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<PlacementPolicyArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<PlacementPolicyArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : PlacementPolicyArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'placementPolicyName': ?placementPolicyName,
      'privateCloudName': privateCloudName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      placementPolicyName: pulumi.decodeOptionalInput(
        map['placementPolicyName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class PlacementPolicyArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PlacementPolicyArgsPropertiesUnion item => item,
    VmHostPlacementPolicyProperties item =>
      PlacementPolicyArgsPropertiesUnionAsVmHostPlacementPolicyProperties(item),
    VmVmPlacementPolicyProperties item =>
      PlacementPolicyArgsPropertiesUnionAsVmVmPlacementPolicyProperties(item),
    Map map => pulumi.decodeObject(
      map,
      PlacementPolicyArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PlacementPolicyArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'VmHost' =>
      PlacementPolicyArgsPropertiesUnionAsVmHostPlacementPolicyProperties(
        VmHostPlacementPolicyProperties.fromMap(map),
      ),
    'VmVm' => PlacementPolicyArgsPropertiesUnionAsVmVmPlacementPolicyProperties(
      VmVmPlacementPolicyProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown PlacementPolicyArgsPropertiesUnion discriminator',
    ),
  };
}

final class const PlacementPolicyArgsPropertiesUnionAsVmHostPlacementPolicyProperties(
  final VmHostPlacementPolicyProperties value,
) extends PlacementPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VmHost', ...value.toMap()};
}

final class const PlacementPolicyArgsPropertiesUnionAsVmVmPlacementPolicyProperties(
  final VmVmPlacementPolicyProperties value,
) extends PlacementPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'VmVm', ...value.toMap()};
}
