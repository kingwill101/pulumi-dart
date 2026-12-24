// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_global_network_endpoint_global_network_endpoint_args_doc}
/// The set of arguments for GlobalNetworkEndpoint.
/// {@endtemplate}
/// {@macro pulumi_compute_global_network_endpoint_global_network_endpoint_args_doc}
class const GlobalNetworkEndpointArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Fully qualified domain name of network endpoint.
  /// This can only be specified when networkEndpointType of the NEG is INTERNET_FQDN_PORT.
  final pulumi.Input<String?>? fqdn,

  /// The global network endpoint group this endpoint is part of.
  required final pulumi.Input<String> globalNetworkEndpointGroup,

  /// IPv4 address external endpoint.
  final pulumi.Input<String?>? ipAddress,

  /// Port number of the external endpoint.
  required final pulumi.Input<int> port,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'fqdn': ?fqdn,
      'globalNetworkEndpointGroup': globalNetworkEndpointGroup,
      'ipAddress': ?ipAddress,
      'port': port,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      globalNetworkEndpointGroup: pulumi.decodeInput(
        map['globalNetworkEndpointGroup'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
