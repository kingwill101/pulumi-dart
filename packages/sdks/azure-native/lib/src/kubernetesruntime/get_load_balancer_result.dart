// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  /// IP Range
  final List<String>? addresses,

  /// Advertise Mode
  final String? advertiseMode,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of BGP peers it should advertise to. Null or empty means to advertise to all peers.
  final List<String>? bgpPeers,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Resource provision state
  final String? provisioningState,

  /// A dynamic label mapping to select related services. For instance, if you want to create a load balancer only for services with label "a=b", then please specify {"a": "b"} in the field.
  final Map<String, String>? serviceSelector,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?addresses,
      'advertiseMode': ?advertiseMode,
      'azureApiVersion': ?azureApiVersion,
      'bgpPeers': ?bgpPeers,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceSelector': ?serviceSelector,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptional(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      advertiseMode: pulumi.decodeOptional(
        map['advertiseMode'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bgpPeers: pulumi.decodeOptional(
        map['bgpPeers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceSelector: pulumi.decodeOptional(
        map['serviceSelector'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
