// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standby_virtual_machine_pool_elasticity_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStandbyVirtualMachinePool.
class const GetStandbyVirtualMachinePoolResult({
  /// Specifies the fully qualified resource ID of a virtual machine scale set the pool is attached to.
  final String? attachedVirtualMachineScaleSetId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the elasticity profile of the standby virtual machine pools.
  final StandbyVirtualMachinePoolElasticityProfileResponse? elasticityProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the desired state of virtual machines in the pool.
  final String? virtualMachineState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedVirtualMachineScaleSetId': ?attachedVirtualMachineScaleSetId,
      'azureApiVersion': ?azureApiVersion,
      'elasticityProfile': ?elasticityProfile?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualMachineState': ?virtualMachineState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedVirtualMachineScaleSetId: pulumi.decodeOptional(
        map['attachedVirtualMachineScaleSetId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      elasticityProfile: pulumi.decodeNullableObject(
        map['elasticityProfile'],
        StandbyVirtualMachinePoolElasticityProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachineState: pulumi.decodeOptional(
        map['virtualMachineState'],
        pulumi.decodeString,
      ),
    );
  }
}
