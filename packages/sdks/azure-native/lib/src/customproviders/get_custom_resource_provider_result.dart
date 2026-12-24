// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rpaction_route_definition_response.dart';
import 'custom_rpresource_type_route_definition_response.dart';
import 'custom_rpvalidations_response.dart';

/// Result data returned by getCustomResourceProvider.
class const GetCustomResourceProviderResult({
  /// A list of actions that the custom resource provider implements.
  final List<CustomRPActionRouteDefinitionResponse>? actions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// The provisioning state of the resource provider.
  final String? provisioningState,

  /// A list of resource types that the custom resource provider implements.
  final List<CustomRPResourceTypeRouteDefinitionResponse>? resourceTypes,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,

  /// A list of validations to run on the custom resource provider's requests.
  final List<CustomRPValidationsResponse>? validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CustomRPActionRouteDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceTypes': ?switch (resourceTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CustomRPResourceTypeRouteDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'type': ?type,
      'validations': ?switch (validations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CustomRPValidationsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRPActionRouteDefinitionResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeOptional(
        map['resourceTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRPResourceTypeRouteDefinitionResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validations: pulumi.decodeOptional(
        map['validations'],
        (value) =>
            pulumi.decodeObjectList(value, CustomRPValidationsResponse.fromMap),
      ),
    );
  }
}
