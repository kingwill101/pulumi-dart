// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getInternetGateway.
class const GetInternetGatewayResult({
  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// ARM Resource ID of the Internet Gateway Rule.
  final String? internetGatewayRuleId,

  /// IPv4 Address of Internet Gateway.
  final String? ipv4Address,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// ARM Resource ID of the Network Fabric Controller.
  final String? networkFabricControllerId,

  /// Port number of Internet Gateway.
  final int? port,

  /// Provisioning state of resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'internetGatewayRuleId': ?internetGatewayRuleId,
      'ipv4Address': ?ipv4Address,
      'location': ?location,
      'name': ?name,
      'networkFabricControllerId': ?networkFabricControllerId,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internetGatewayRuleId: pulumi.decodeOptional(
        map['internetGatewayRuleId'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeOptional(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkFabricControllerId: pulumi.decodeOptional(
        map['networkFabricControllerId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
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
    );
  }
}
