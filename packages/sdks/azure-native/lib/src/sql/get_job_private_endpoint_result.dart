// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getJobPrivateEndpoint.
class const GetJobPrivateEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Private endpoint id of the private endpoint.
  final String? privateEndpointId,

  /// ARM resource id of the server the private endpoint will target.
  final String? targetServerAzureResourceId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'privateEndpointId': ?privateEndpointId,
      'targetServerAzureResourceId': ?targetServerAzureResourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointId: pulumi.decodeOptional(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
      targetServerAzureResourceId: pulumi.decodeOptional(
        map['targetServerAzureResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
