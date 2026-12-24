// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_directory_result_properties_response.dart';

/// Result data returned by getSubscriptionTarDirectory.
class const GetSubscriptionTarDirectoryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified ID for the Subscription Changed Directory resource.
  final String? id,

  /// Subscription Name.
  final String? name,

  /// Subscription Changed Target Directory response properties.
  final TargetDirectoryResultPropertiesResponse? properties,

  /// Resource type, Microsoft.Subscription/changeTenantRequest.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      properties: pulumi.decodeNullableObject(
        map['properties'],
        TargetDirectoryResultPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
