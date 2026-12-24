// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiGatewayConfigConnection.
class const GetApiGatewayConfigConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The default hostname of the data-plane gateway.
  final String? defaultHostname,

  /// ETag of the resource.
  final String? etag,

  /// The hostnames of the data-plane gateway to which requests can be sent.
  final List<String>? hostnames,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The current provisioning state of the API Management gateway config connection
  final String? provisioningState,

  /// The link to the API Management service workspace.
  final String? sourceId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultHostname': ?defaultHostname,
      'etag': ?etag,
      'hostnames': ?hostnames,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceId': ?sourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultHostname: pulumi.decodeOptional(
        map['defaultHostname'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptional(map['sourceId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
