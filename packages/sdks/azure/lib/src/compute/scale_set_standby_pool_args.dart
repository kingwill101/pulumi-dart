// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_set_standby_pool_elasticity_profile.dart';

/// {@template pulumi_compute_scale_set_standby_pool_scale_set_standby_pool_args_doc}
/// The set of arguments for ScaleSetStandbyPool.
/// {@endtemplate}
/// {@macro pulumi_compute_scale_set_standby_pool_scale_set_standby_pool_args_doc}
class const ScaleSetStandbyPoolArgs({
  /// Specifies the fully qualified resource ID of a virtual machine scale set the pool is attached to.
  required final pulumi.Input<String> attachedVirtualMachineScaleSetId,

  /// An `elasticityProfile` block as defined below.
  required final pulumi.Input<ScaleSetStandbyPoolElasticityProfile>
  elasticityProfile,

  /// Specifies the Azure Region where the Standby Pool should exist. Changing this forces a new Standby Pool to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Standby Pool. Changing this forces a new Standby Pool to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Standby Pool should exist. Changing this forces a new Standby Pool to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Standby Pool.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the desired state of virtual machines in the pool. Possible values are `Deallocated`, `Hibernated` and `Running`.
  required final pulumi.Input<String> virtualMachineState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedVirtualMachineScaleSetId': attachedVirtualMachineScaleSetId,
      'elasticityProfile':
          pulumi.Input.mapInputValue<
            ScaleSetStandbyPoolElasticityProfile,
            Map<String, dynamic>
          >(elasticityProfile, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualMachineState': virtualMachineState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedVirtualMachineScaleSetId: pulumi.decodeInput(
        map['attachedVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      elasticityProfile: pulumi.decodeObjectInput(
        map['elasticityProfile'],
        ScaleSetStandbyPoolElasticityProfile.fromMap,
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
      virtualMachineState: pulumi.decodeInput(
        map['virtualMachineState'],
        pulumi.decodeString,
      ),
    );
  }
}
