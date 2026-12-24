// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDedicatedCloudService.
class const GetDedicatedCloudServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// gateway Subnet for the account. It will collect the subnet address and always treat it as /28
  final String? gatewaySubnet,

  /// /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/dedicatedCloudServices/{dedicatedCloudServiceName}
  final String? id,

  /// indicates whether account onboarded or not in a given region
  final String? isAccountOnboarded,

  /// Azure region
  final String? location,

  /// {dedicatedCloudServiceName}
  final String? name,

  /// total nodes purchased
  final int? nodes,

  /// link to a service management web portal
  final String? serviceURL,

  /// The list of tags
  final Map<String, String>? tags,

  /// {resourceProviderNamespace}/{resourceType}
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'gatewaySubnet': ?gatewaySubnet,
      'id': ?id,
      'isAccountOnboarded': ?isAccountOnboarded,
      'location': ?location,
      'name': ?name,
      'nodes': ?nodes,
      'serviceURL': ?serviceURL,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      gatewaySubnet: pulumi.decodeOptional(
        map['gatewaySubnet'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAccountOnboarded: pulumi.decodeOptional(
        map['isAccountOnboarded'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodes: pulumi.decodeOptional(map['nodes'], pulumi.decodeInt),
      serviceURL: pulumi.decodeOptional(map['serviceURL'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
