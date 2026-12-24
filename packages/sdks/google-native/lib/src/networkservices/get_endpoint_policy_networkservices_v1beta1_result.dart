// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_matcher_response_networkservices_v1beta1.dart';
import 'traffic_port_selector_response_networkservices_v1beta1.dart';

/// Result data returned by getEndpointPolicy.
class const GetEndpointPolicyNetworkservicesV1beta1Result({
  /// Optional. This field specifies the URL of AuthorizationPolicy resource that applies authorization policies to the inbound traffic at the matched endpoints. Refer to Authorization. If this field is not specified, authorization is disabled(no authz checks) for this endpoint.
  final String? authorizationPolicy,

  /// Optional. A URL referring to a ClientTlsPolicy resource. ClientTlsPolicy can be set to specify the authentication for traffic from the proxy to the actual endpoints. More specifically, it is applied to the outgoing traffic from the proxy to the endpoint. This is typically used for sidecar model where the proxy identifies itself as endpoint to the control plane, with the connection between sidecar and endpoint requiring authentication. If this field is not set, authentication is disabled(open). Applicable only when EndpointPolicyType is SIDECAR_PROXY.
  final String? clientTlsPolicy,

  /// The timestamp when the resource was created.
  final String? createTime,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final String? description,

  /// A matcher that selects endpoints to which the policies should be applied.
  final EndpointMatcherResponseNetworkservicesV1beta1? endpointMatcher,

  /// Optional. Set of label tags associated with the EndpointPolicy resource.
  final Map<String, String>? labels,

  /// Name of the EndpointPolicy resource. It matches pattern `projects/{project}/locations/global/endpointPolicies/{endpoint_policy}`.
  final String? name,

  /// Optional. A URL referring to ServerTlsPolicy resource. ServerTlsPolicy is used to determine the authentication policy to be applied to terminate the inbound traffic at the identified backends. If this field is not set, authentication is disabled(open) for this endpoint.
  final String? serverTlsPolicy,

  /// Optional. Port selector for the (matched) endpoints. If no port selector is provided, the matched config is applied to all ports.
  final TrafficPortSelectorResponseNetworkservicesV1beta1? trafficPortSelector,

  /// The type of endpoint policy. This is primarily used to validate the configuration.
  final String? type,

  /// The timestamp when the resource was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationPolicy': ?authorizationPolicy,
      'clientTlsPolicy': ?clientTlsPolicy,
      'createTime': ?createTime,
      'description': ?description,
      'endpointMatcher': ?endpointMatcher?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'serverTlsPolicy': ?serverTlsPolicy,
      'trafficPortSelector': ?trafficPortSelector?.toMap(),
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationPolicy: pulumi.decodeOptional(
        map['authorizationPolicy'],
        pulumi.decodeString,
      ),
      clientTlsPolicy: pulumi.decodeOptional(
        map['clientTlsPolicy'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpointMatcher: pulumi.decodeNullableObject(
        map['endpointMatcher'],
        EndpointMatcherResponseNetworkservicesV1beta1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serverTlsPolicy: pulumi.decodeOptional(
        map['serverTlsPolicy'],
        pulumi.decodeString,
      ),
      trafficPortSelector: pulumi.decodeNullableObject(
        map['trafficPortSelector'],
        TrafficPortSelectorResponseNetworkservicesV1beta1.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
