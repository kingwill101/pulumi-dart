// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_sku_response.dart';
import 'dedicated_capacity_administrators_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCapacityDetails.
class const GetCapacityDetailsResult({
  /// A collection of Dedicated capacity administrators
  final DedicatedCapacityAdministratorsResponse? administration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Capacity name
  final String? friendlyName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Specifies the generation of the Power BI Embedded capacity. If no value is specified, the default value 'Gen2' is used. [Learn More](https://docs.microsoft.com/power-bi/developer/embedded/power-bi-embedded-generation-2)
  final String? mode,

  /// The name of the resource
  final String? name,

  /// The current deployment state of PowerBI Dedicated resource. The provisioningState is to indicate states for resource provisioning.
  final String? provisioningState,

  /// The SKU of the PowerBI Dedicated capacity resource.
  final CapacitySkuResponse? sku,

  /// The current state of PowerBI Dedicated resource. The state is to indicate more states outside of resource provisioning.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Tenant ID for the capacity. Used for creating Pro Plus capacity.
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administration': ?administration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'location': ?location,
      'mode': ?mode,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administration: pulumi.decodeNullableObject(
        map['administration'],
        DedicatedCapacityAdministratorsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], CapacitySkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
