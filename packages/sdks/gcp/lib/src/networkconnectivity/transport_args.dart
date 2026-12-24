// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_transport_transport_args_doc}
/// The set of arguments for Transport.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_transport_transport_args_doc}
class const TransportArgs({
  /// (Optional, Beta)
  /// Administrative state of the underlying connectivity. If set to true (default), connectivity should be available between your environments. If set to false, the connectivity over these links is disabled. Disabling your Transport does not affect billing, and retains the underlying network bandwidth associated with the connectivity.
  final pulumi.Input<bool?>? adminEnabled,

  /// List of IP Prefixes that will be advertised to the remote provider. Both IPv4 and IPv6 addresses are supported.
  final pulumi.Input<List<String>?>? advertisedRoutes,

  /// Controls whether resources proposed by the Transport are automatically accepted on behalf of the user.
  final pulumi.Input<bool?>? autoAccept,

  /// Bandwidth of the Transport. This must be one of the supported bandwidths for the remote profile.
  final pulumi.Input<String?>? bandwidth,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// The NCC Hub that the Transport should attach to. The hub must be in the same project as the Transport.
  final pulumi.Input<String?>? hub,

  /// Optional labels in key:value format. For more information about labels, see [Requirements for labels](https://cloud.google.com/resource-manager/docs/creating-managing-labels#requirements).
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// [Output only] The maximum transmission unit (MTU) of a packet that can be sent over this transport.
  final pulumi.Input<int?>? mtuLimit,

  /// Name of the resource, see google.aip.dev/122 for resource naming.
  final pulumi.Input<String?>? name,

  /// Resource URL of the Network that will be peered with this Transport. This field must be provided during resource creation and cannot be changed.
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Key used for establishing a connection with the remote transport. This key can only be provided if the profile supports an INPUT key flow and the resource is in the PENDING_KEY state.
  final pulumi.Input<String?>? providedActivationKey,

  /// Controls whether a Routing VPC Spoke should be created and attached to the NCC Hub.
  final pulumi.Input<bool?>? pscRoutingEnabled,

  /// The region of this resource. This is required to construct the resource name, but is not sent to the API since the region is already contained in the parent field.
  required final pulumi.Input<String> region,

  /// The user supplied account id for the CSP associated with the remote profile.
  final pulumi.Input<String?>? remoteAccountId,

  /// Resource URL of the remoteTransportProfile that this Transport is
  /// connecting to.
  required final pulumi.Input<String> remoteProfile,

  /// IP version stack for the established connectivity.
  /// Possible values are: `IPV4_IPV6`, `IPV4_ONLY`.
  final pulumi.Input<String?>? stackType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminEnabled': ?adminEnabled,
      'advertisedRoutes': ?advertisedRoutes,
      'autoAccept': ?autoAccept,
      'bandwidth': ?bandwidth,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'hub': ?hub,
      'labels': ?labels,
      'mtuLimit': ?mtuLimit,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'providedActivationKey': ?providedActivationKey,
      'pscRoutingEnabled': ?pscRoutingEnabled,
      'region': region,
      'remoteAccountId': ?remoteAccountId,
      'remoteProfile': remoteProfile,
      'stackType': ?stackType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminEnabled: pulumi.decodeOptionalInput(
        map['adminEnabled'],
        pulumi.decodeBool,
      ),
      advertisedRoutes: pulumi.decodeOptionalInput(
        map['advertisedRoutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoAccept: pulumi.decodeOptionalInput(
        map['autoAccept'],
        pulumi.decodeBool,
      ),
      bandwidth: pulumi.decodeOptionalInput(
        map['bandwidth'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hub: pulumi.decodeOptionalInput(map['hub'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mtuLimit: pulumi.decodeOptionalInput(map['mtuLimit'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      providedActivationKey: pulumi.decodeOptionalInput(
        map['providedActivationKey'],
        pulumi.decodeString,
      ),
      pscRoutingEnabled: pulumi.decodeOptionalInput(
        map['pscRoutingEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      remoteAccountId: pulumi.decodeOptionalInput(
        map['remoteAccountId'],
        pulumi.decodeString,
      ),
      remoteProfile: pulumi.decodeInput(
        map['remoteProfile'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
    );
  }
}
