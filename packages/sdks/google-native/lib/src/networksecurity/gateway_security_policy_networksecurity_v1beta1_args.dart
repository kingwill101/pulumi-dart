// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_v1beta1_gateway_security_policy_networksecurity_v1beta1_args_doc}
/// The set of arguments for GatewaySecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_gateway_security_policy_networksecurity_v1beta1_args_doc}
class const GatewaySecurityPolicyNetworksecurityV1beta1Args({
  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Required. Short name of the GatewaySecurityPolicy resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "gateway_security_policy1".
  required final pulumi.Input<String> gatewaySecurityPolicyId,
  final pulumi.Input<String?>? location,

  /// Name of the resource. Name is of the form projects/{project}/locations/{location}/gatewaySecurityPolicies/{gateway_security_policy} gateway_security_policy should match the pattern:(^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$).
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. Name of a TLS Inspection Policy resource that defines how TLS inspection will be performed for any rule(s) which enables it.
  final pulumi.Input<String?>? tlsInspectionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gatewaySecurityPolicyId': gatewaySecurityPolicyId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'tlsInspectionPolicy': ?tlsInspectionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gatewaySecurityPolicyId: pulumi.decodeInput(
        map['gatewaySecurityPolicyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tlsInspectionPolicy: pulumi.decodeOptionalInput(
        map['tlsInspectionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
