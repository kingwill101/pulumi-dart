// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getDedicatedHub.
class const GetDedicatedHubResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Designation of hub resource allocation (Pooled or Reserved)
  final String? designation,

  /// Firewall Policy Resource ID
  final String? firewallPolicyResourceId,

  /// Firewall Resource ID
  final String? firewallResourceId,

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

  /// Virtual Hub Resource ID
  final String? vHubResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'designation': ?designation,
      'firewallPolicyResourceId': ?firewallPolicyResourceId,
      'firewallResourceId': ?firewallResourceId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vHubResourceId': ?vHubResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      designation: pulumi.decodeOptional(
        map['designation'],
        pulumi.decodeString,
      ),
      firewallPolicyResourceId: pulumi.decodeOptional(
        map['firewallPolicyResourceId'],
        pulumi.decodeString,
      ),
      firewallResourceId: pulumi.decodeOptional(
        map['firewallResourceId'],
        pulumi.decodeString,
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
      vHubResourceId: pulumi.decodeOptional(
        map['vHubResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
