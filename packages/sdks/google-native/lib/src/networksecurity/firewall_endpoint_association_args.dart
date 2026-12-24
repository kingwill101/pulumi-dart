// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_firewall_endpoint_association_args_doc}
/// The set of arguments for FirewallEndpointAssociation.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_firewall_endpoint_association_args_doc}
class const FirewallEndpointAssociationArgs({
  /// The URL of the FirewallEndpoint that is being associated.
  required final pulumi.Input<String> firewallEndpoint,

  /// Optional. Id of the requesting object. If auto-generating Id server-side, remove this field and firewall_endpoint_association_id from the method_signature of Create RPC.
  final pulumi.Input<String?>? firewallEndpointAssociationId,

  /// Optional. Labels as key value pairs
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The URL of the network that is being associated.
  required final pulumi.Input<String> network,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Optional. The URL of the TlsInspectionPolicy that is being associated.
  final pulumi.Input<String?>? tlsInspectionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallEndpoint': firewallEndpoint,
      'firewallEndpointAssociationId': ?firewallEndpointAssociationId,
      'labels': ?labels,
      'location': ?location,
      'network': network,
      'project': ?project,
      'requestId': ?requestId,
      'tlsInspectionPolicy': ?tlsInspectionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallEndpoint: pulumi.decodeInput(
        map['firewallEndpoint'],
        pulumi.decodeString,
      ),
      firewallEndpointAssociationId: pulumi.decodeOptionalInput(
        map['firewallEndpointAssociationId'],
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
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      tlsInspectionPolicy: pulumi.decodeOptionalInput(
        map['tlsInspectionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
