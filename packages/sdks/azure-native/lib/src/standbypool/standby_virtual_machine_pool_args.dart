// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standby_virtual_machine_pool_elasticity_profile.dart';

/// {@template pulumi_standbypool_standby_virtual_machine_pool_args_doc}
/// The set of arguments for StandbyVirtualMachinePool.
/// {@endtemplate}
/// {@macro pulumi_standbypool_standby_virtual_machine_pool_args_doc}
class const StandbyVirtualMachinePoolArgs({
  /// Specifies the fully qualified resource ID of a virtual machine scale set the pool is attached to.
  final pulumi.Input<String?>? attachedVirtualMachineScaleSetId,

  /// Specifies the elasticity profile of the standby virtual machine pools.
  final pulumi.Input<StandbyVirtualMachinePoolElasticityProfile?>?
  elasticityProfile,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the standby virtual machine pool
  final pulumi.Input<String?>? standbyVirtualMachinePoolName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the desired state of virtual machines in the pool.
  required final pulumi.Input<dynamic> virtualMachineState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedVirtualMachineScaleSetId': ?attachedVirtualMachineScaleSetId,
      'elasticityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            StandbyVirtualMachinePoolElasticityProfile,
            Map<String, dynamic>
          >(elasticityProfile, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'standbyVirtualMachinePoolName': ?standbyVirtualMachinePoolName,
      'tags': ?tags,
      'virtualMachineState': virtualMachineState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedVirtualMachineScaleSetId: pulumi.decodeOptionalInput(
        map['attachedVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      elasticityProfile: pulumi.decodeOptionalObjectInput(
        map['elasticityProfile'],
        StandbyVirtualMachinePoolElasticityProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standbyVirtualMachinePoolName: pulumi.decodeOptionalInput(
        map['standbyVirtualMachinePoolName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineState: pulumi.decodeInput(
        map['virtualMachineState'],
        (value) => value,
      ),
    );
  }
}
