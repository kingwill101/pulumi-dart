// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_matcher_networkservices_v1beta1.dart';
import 'endpoint_policy_type_networkservices_v1beta1.dart';
import 'traffic_port_selector_networkservices_v1beta1.dart';

/// {@template pulumi_networkservices_v1beta1_endpoint_policy_networkservices_v1beta1_args_doc}
/// The set of arguments for EndpointPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_endpoint_policy_networkservices_v1beta1_args_doc}
class const EndpointPolicyNetworkservicesV1beta1Args({
  /// Optional. This field specifies the URL of AuthorizationPolicy resource that applies authorization policies to the inbound traffic at the matched endpoints. Refer to Authorization. If this field is not specified, authorization is disabled(no authz checks) for this endpoint.
  final pulumi.Input<String?>? authorizationPolicy,

  /// Optional. A URL referring to a ClientTlsPolicy resource. ClientTlsPolicy can be set to specify the authentication for traffic from the proxy to the actual endpoints. More specifically, it is applied to the outgoing traffic from the proxy to the endpoint. This is typically used for sidecar model where the proxy identifies itself as endpoint to the control plane, with the connection between sidecar and endpoint requiring authentication. If this field is not set, authentication is disabled(open). Applicable only when EndpointPolicyType is SIDECAR_PROXY.
  final pulumi.Input<String?>? clientTlsPolicy,

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// A matcher that selects endpoints to which the policies should be applied.
  required final pulumi.Input<EndpointMatcherNetworkservicesV1beta1>
  endpointMatcher,

  /// Required. Short name of the EndpointPolicy resource to be created. E.g. "CustomECS".
  required final pulumi.Input<String> endpointPolicyId,

  /// Optional. Set of label tags associated with the EndpointPolicy resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Name of the EndpointPolicy resource. It matches pattern `projects/{project}/locations/global/endpointPolicies/{endpoint_policy}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. A URL referring to ServerTlsPolicy resource. ServerTlsPolicy is used to determine the authentication policy to be applied to terminate the inbound traffic at the identified backends. If this field is not set, authentication is disabled(open) for this endpoint.
  final pulumi.Input<String?>? serverTlsPolicy,

  /// Optional. Port selector for the (matched) endpoints. If no port selector is provided, the matched config is applied to all ports.
  final pulumi.Input<TrafficPortSelectorNetworkservicesV1beta1?>?
  trafficPortSelector,

  /// The type of endpoint policy. This is primarily used to validate the configuration.
  required final pulumi.Input<EndpointPolicyTypeNetworkservicesV1beta1> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationPolicy': ?authorizationPolicy,
      'clientTlsPolicy': ?clientTlsPolicy,
      'description': ?description,
      'endpointMatcher':
          pulumi.Input.mapInputValue<
            EndpointMatcherNetworkservicesV1beta1,
            Map<String, dynamic>
          >(endpointMatcher, (value) => value.toMap()),
      'endpointPolicyId': endpointPolicyId,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serverTlsPolicy': ?serverTlsPolicy,
      'trafficPortSelector':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPortSelectorNetworkservicesV1beta1,
            Map<String, dynamic>
          >(trafficPortSelector, (value) => value.toMap()),
      'type':
          pulumi.Input.mapInputValue<
            EndpointPolicyTypeNetworkservicesV1beta1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationPolicy: pulumi.decodeOptionalInput(
        map['authorizationPolicy'],
        pulumi.decodeString,
      ),
      clientTlsPolicy: pulumi.decodeOptionalInput(
        map['clientTlsPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointMatcher: pulumi.decodeObjectInput(
        map['endpointMatcher'],
        EndpointMatcherNetworkservicesV1beta1.fromMap,
      ),
      endpointPolicyId: pulumi.decodeInput(
        map['endpointPolicyId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serverTlsPolicy: pulumi.decodeOptionalInput(
        map['serverTlsPolicy'],
        pulumi.decodeString,
      ),
      trafficPortSelector: pulumi.decodeOptionalObjectInput(
        map['trafficPortSelector'],
        TrafficPortSelectorNetworkservicesV1beta1.fromMap,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        EndpointPolicyTypeNetworkservicesV1beta1.fromValue,
      ),
    );
  }
}
