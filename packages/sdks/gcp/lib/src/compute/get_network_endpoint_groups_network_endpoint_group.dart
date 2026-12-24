// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkEndpointGroupsNetworkEndpointGroup({
  /// The default port used if the port number is not specified in the
  /// network endpoint.
  required final pulumi.Input<int> defaultPort,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// An optional description of this resource. Provide this property when
  /// you create the resource.
  required final pulumi.Input<String> description,

  /// The uniquely generated identifier for the resource. This identifier is defined by the server.
  required final pulumi.Input<int> generatedId,

  /// Name of the resource; provided by the client when the resource is
  /// created. The name must be 1-63 characters long, and comply with
  /// RFC1035. Specifically, the name must be 1-63 characters long and match
  /// the regular expression 'a-z?' which means the
  /// first character must be a lowercase letter, and all following
  /// characters must be a dash, lowercase letter, or digit, except the last
  /// character, which cannot be a dash.
  required final pulumi.Input<String> name,

  /// The network to which all network endpoints in the NEG belong.
  /// Uses "default" project network if unspecified.
  required final pulumi.Input<String> network,

  /// Type of network endpoints in this network endpoint group.
  /// NON_GCP_PRIVATE_IP_PORT is used for hybrid connectivity network
  /// endpoint groups (see https://cloud.google.com/load-balancing/docs/hybrid).
  /// Note that NON_GCP_PRIVATE_IP_PORT can only be used with Backend Services
  /// that 1) have the following load balancing schemes: EXTERNAL, EXTERNAL_MANAGED,
  /// INTERNAL_MANAGED, and INTERNAL_SELF_MANAGED and 2) support the RATE or
  /// CONNECTION balancing modes.
  ///
  /// Possible values include: GCE_VM_IP, GCE_VM_IP_PORT, NON_GCP_PRIVATE_IP_PORT, INTERNET_IP_PORT, INTERNET_FQDN_PORT, SERVERLESS, and PRIVATE_SERVICE_CONNECT. Default value: "GCE_VM_IP_PORT" Possible values: ["GCE_VM_IP", "GCE_VM_IP_PORT", "NON_GCP_PRIVATE_IP_PORT", "INTERNET_IP_PORT", "INTERNET_FQDN_PORT", "SERVERLESS", "PRIVATE_SERVICE_CONNECT", "GCE_VM_IP_DEDICATED_BACKEND"]
  required final pulumi.Input<String> networkEndpointType,

  /// The ID of the project to list Network Endpoint Groups in. If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,
  required final pulumi.Input<String> selfLink,

  /// Number of network endpoints in the network endpoint group.
  required final pulumi.Input<int> size,

  /// Optional subnetwork to which all network endpoints in the NEG belong.
  required final pulumi.Input<String> subnetwork,

  /// The zone to list Network Endpoint Groups for. If `zone` is not specified, the provider-level zone must be set and is used
  /// instead.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPort': defaultPort,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'generatedId': generatedId,
      'name': name,
      'network': network,
      'networkEndpointType': networkEndpointType,
      'project': project,
      'selfLink': selfLink,
      'size': size,
      'subnetwork': subnetwork,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPort: pulumi.decodeInput(map['defaultPort'], pulumi.decodeInt),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      generatedId: pulumi.decodeInput(map['generatedId'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkEndpointType: pulumi.decodeInput(
        map['networkEndpointType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
