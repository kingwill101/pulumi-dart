// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_policy_response.dart';

/// Result data returned by getRoutingIntent.
class const GetRoutingIntentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The provisioning state of the RoutingIntent resource.
  final String? provisioningState,

  /// List of routing policies.
  final List<RoutingPolicyResponse>? routingPolicies,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'routingPolicies': ?switch (routingPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoutingPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routingPolicies: pulumi.decodeOptional(
        map['routingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RoutingPolicyResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
