// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_policy_definition.dart';

/// Service End point policy resource.
class const ServiceEndpointPolicy({
  /// A collection of contextual service endpoint policy.
  final pulumi.Input<List<String>?>? contextualServiceEndpointPolicies,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The alias indicating if the policy belongs to a service
  final pulumi.Input<String?>? serviceAlias,

  /// A collection of service endpoint policy definitions of the service endpoint policy.
  final pulumi.Input<List<ServiceEndpointPolicyDefinition>?>?
  serviceEndpointPolicyDefinitions,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextualServiceEndpointPolicies': ?contextualServiceEndpointPolicies,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'serviceAlias': ?serviceAlias,
      'serviceEndpointPolicyDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicyDefinition>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextualServiceEndpointPolicies: pulumi.decodeOptionalInput(
        map['contextualServiceEndpointPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      serviceAlias: pulumi.decodeOptionalInput(
        map['serviceAlias'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyDefinitions: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyDefinition.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
