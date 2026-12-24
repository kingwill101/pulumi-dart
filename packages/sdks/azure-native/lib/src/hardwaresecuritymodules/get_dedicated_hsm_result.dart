// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_profile_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDedicatedHsm.
class const GetDedicatedHsmResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Specifies the management network interfaces of the dedicated hsm.
  final NetworkProfileResponse? managementNetworkProfile,

  /// The name of the resource
  final String? name,

  /// Specifies the network interfaces of the dedicated hsm.
  final NetworkProfileResponse? networkProfile,

  /// Provisioning state.
  final String? provisioningState,

  /// SKU details
  final SkuResponse? sku,

  /// This field will be used when RP does not support Availability zones.
  final String? stampId,

  /// Resource Status Message.
  final String? statusMessage,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The Dedicated Hsm zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'managementNetworkProfile': ?managementNetworkProfile?.toMap(),
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'stampId': ?stampId,
      'statusMessage': ?statusMessage,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementNetworkProfile: pulumi.decodeNullableObject(
        map['managementNetworkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      stampId: pulumi.decodeOptional(map['stampId'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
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
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
