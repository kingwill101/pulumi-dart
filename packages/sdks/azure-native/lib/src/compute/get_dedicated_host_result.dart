// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_host_instance_view_response.dart';
import 'sku_response.dart';
import 'sub_resource_read_only_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDedicatedHost.
class const GetDedicatedHostResult({
  /// Specifies whether the dedicated host should be replaced automatically in case of a failure. The value is defaulted to 'true' when not provided.
  final bool? autoReplaceOnFailure,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique id generated and assigned to the dedicated host by the platform. Does not change throughout the lifetime of the host.
  final String? hostId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The dedicated host instance view.
  final DedicatedHostInstanceViewResponse? instanceView,

  /// Specifies the software license type that will be applied to the VMs deployed on the dedicated host. Possible values are: **None,** **Windows_Server_Hybrid,** **Windows_Server_Perpetual.** The default value is: **None.**
  final String? licenseType,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Fault domain of the dedicated host within a dedicated host group.
  final int? platformFaultDomain,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The date when the host was first provisioned.
  final String? provisioningTime,

  /// SKU of the dedicated host for Hardware Generation and VM family. Only name is required to be set. List Microsoft.Compute SKUs for a list of possible values.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Specifies the time at which the Dedicated Host resource was created. Minimum api-version: 2021-11-01.
  final String? timeCreated,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A list of references to all virtual machines in the Dedicated Host.
  final List<SubResourceReadOnlyResponse>? virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoReplaceOnFailure': ?autoReplaceOnFailure,
      'azureApiVersion': ?azureApiVersion,
      'hostId': ?hostId,
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'licenseType': ?licenseType,
      'location': ?location,
      'name': ?name,
      'platformFaultDomain': ?platformFaultDomain,
      'provisioningState': ?provisioningState,
      'provisioningTime': ?provisioningTime,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'type': ?type,
      'virtualMachines': ?switch (virtualMachines) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SubResourceReadOnlyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoReplaceOnFailure: pulumi.decodeOptional(
        map['autoReplaceOnFailure'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeOptional(map['hostId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        DedicatedHostInstanceViewResponse.fromMap,
      ),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformFaultDomain: pulumi.decodeOptional(
        map['platformFaultDomain'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      provisioningTime: pulumi.decodeOptional(
        map['provisioningTime'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachines: pulumi.decodeOptional(
        map['virtualMachines'],
        (value) =>
            pulumi.decodeObjectList(value, SubResourceReadOnlyResponse.fromMap),
      ),
    );
  }
}
