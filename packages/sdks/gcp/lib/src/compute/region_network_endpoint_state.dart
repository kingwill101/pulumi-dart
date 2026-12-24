// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegionNetworkEndpoint resources.
class const RegionNetworkEndpointState({
  /// Client destination port for the `GCE_VM_IP_PORTMAP` NEG.
  final pulumi.Input<int?>? clientDestinationPort,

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

  /// The name for a specific VM instance that the IP address belongs to.
  /// This is required for network endpoints of type GCE_VM_IP_PORTMAP.
  final pulumi.Input<String?>? instance,

  /// IPv4 address external endpoint.
  /// This can only be specified when networkEndpointType of the NEG is INTERNET_IP_PORT.
  final pulumi.Input<String?>? ipAddress,

  /// The unique identifier number for the resource. This identifier is defined by the server.
  final pulumi.Input<int?>? networkEndpointId,

  /// Port number of network endpoint.
  final pulumi.Input<int?>? port,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the containing network endpoint group is located.
  final pulumi.Input<String?>? region,

  /// The network endpoint group this endpoint is part of.
  final pulumi.Input<String?>? regionNetworkEndpointGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientDestinationPort': ?clientDestinationPort,
      'deletionPolicy': ?deletionPolicy,
      'fqdn': ?fqdn,
      'instance': ?instance,
      'ipAddress': ?ipAddress,
      'networkEndpointId': ?networkEndpointId,
      'port': ?port,
      'project': ?project,
      'region': ?region,
      'regionNetworkEndpointGroup': ?regionNetworkEndpointGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientDestinationPort: pulumi.decodeOptionalInput(
        map['clientDestinationPort'],
        pulumi.decodeInt,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      networkEndpointId: pulumi.decodeOptionalInput(
        map['networkEndpointId'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionNetworkEndpointGroup: pulumi.decodeOptionalInput(
        map['regionNetworkEndpointGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
