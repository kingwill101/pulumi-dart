// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_endpoint_list_network_endpoint.dart';

/// {@template pulumi_compute_network_endpoint_list_network_endpoint_list_args_doc}
/// The set of arguments for NetworkEndpointList.
/// {@endtemplate}
/// {@macro pulumi_compute_network_endpoint_list_network_endpoint_list_args_doc}
class const NetworkEndpointListArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The network endpoint group these endpoints are part of.
  required final pulumi.Input<String> networkEndpointGroup,

  /// The network endpoints to be added to the enclosing network endpoint group
  /// (NEG). Each endpoint specifies an IP address and port, along with
  /// additional information depending on the NEG type.
  /// Structure is documented below.
  final pulumi.Input<List<NetworkEndpointListNetworkEndpoint>?>?
  networkEndpoints,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Zone where the containing network endpoint group is located.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'networkEndpointGroup': networkEndpointGroup,
      'networkEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkEndpointListNetworkEndpoint>,
            List<Map<String, dynamic>>
          >(
            networkEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkEndpointListNetworkEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      networkEndpointGroup: pulumi.decodeInput(
        map['networkEndpointGroup'],
        pulumi.decodeString,
      ),
      networkEndpoints: pulumi.decodeOptionalInput(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkEndpointListNetworkEndpoint.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
