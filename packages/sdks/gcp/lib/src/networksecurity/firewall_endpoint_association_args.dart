// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_firewall_endpoint_association_firewall_endpoint_association_args_doc}
/// The set of arguments for FirewallEndpointAssociation.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_firewall_endpoint_association_firewall_endpoint_association_args_doc}
class const FirewallEndpointAssociationArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether the association is disabled. True indicates that traffic will not be intercepted.
  /// &gt; **Note:** The API will reject the request if this value is set to true when creating the resource,
  /// otherwise on an update the association can be disabled.
  final pulumi.Input<bool?>? disabled,

  /// The URL of the firewall endpoint that is being associated.
  required final pulumi.Input<String> firewallEndpoint,

  /// A map of key/value label pairs to assign to the resource.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location (zone) of the firewall endpoint association.
  required final pulumi.Input<String> location,

  /// The name of the firewall endpoint association resource.
  final pulumi.Input<String?>? name,

  /// The URL of the network that is being associated.
  required final pulumi.Input<String> network,

  /// The name of the parent this firewall endpoint association belongs to.
  /// Format: projects/{project_id}.
  final pulumi.Input<String?>? parent,

  /// The URL of the TlsInspectionPolicy that is being associated.
  final pulumi.Input<String?>? tlsInspectionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'firewallEndpoint': firewallEndpoint,
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'network': network,
      'parent': ?parent,
      'tlsInspectionPolicy': ?tlsInspectionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      firewallEndpoint: pulumi.decodeInput(
        map['firewallEndpoint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      tlsInspectionPolicy: pulumi.decodeOptionalInput(
        map['tlsInspectionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
