// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpntunnel_cipher_suite.dart';
import 'vpntunnel_params.dart';

/// {@template pulumi_compute_v_pntunnel_vpntunnel_args_doc}
/// The set of arguments for VPNTunnel.
/// {@endtemplate}
/// {@macro pulumi_compute_v_pntunnel_vpntunnel_args_doc}
class const VPNTunnelArgs({
  /// User specified list of ciphers to use for the phase 1 and phase 2 of the IKE protocol.
  /// Structure is documented below.
  final pulumi.Input<VPNTunnelCipherSuite?>? cipherSuite,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// IKE protocol version to use when establishing the VPN tunnel with
  /// peer VPN gateway.
  /// Acceptable IKE versions are 1 or 2. Default version is 2.
  final pulumi.Input<int?>? ikeVersion,

  /// Labels to apply to this VpnTunnel.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Local traffic selector to use when establishing the VPN tunnel with
  /// peer VPN gateway. The value should be a CIDR formatted string,
  /// for example `192.168.0.0/16`. The ranges should be disjoint.
  /// Only IPv4 is supported.
  final pulumi.Input<List<String>?>? localTrafficSelectors,

  /// Name of the resource. The name must be 1-63 characters long, and
  /// comply with RFC1035. Specifically, the name must be 1-63
  /// characters long and match the regular expression
  /// `a-z?` which means the first character
  /// must be a lowercase letter, and all following characters must
  /// be a dash, lowercase letter, or digit,
  /// except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<VPNTunnelParams?>? params,

  /// URL of the peer side external VPN gateway to which this VPN tunnel is connected.
  final pulumi.Input<String?>? peerExternalGateway,

  /// The interface ID of the external VPN gateway to which this VPN tunnel is connected.
  final pulumi.Input<int?>? peerExternalGatewayInterface,

  /// URL of the peer side HA GCP VPN gateway to which this VPN tunnel is connected.
  /// If provided, the VPN tunnel will automatically use the same vpnGatewayInterface
  /// ID in the peer GCP VPN gateway.
  /// This field must reference a `gcp.compute.HaVpnGateway` resource.
  final pulumi.Input<String?>? peerGcpGateway,

  /// IP address of the peer VPN gateway. Only IPv4 is supported.
  final pulumi.Input<String?>? peerIp,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region where the tunnel is located. If unset, is set to the region of `targetVpnGateway`.
  final pulumi.Input<String?>? region,

  /// Remote traffic selector to use when establishing the VPN tunnel with
  /// peer VPN gateway. The value should be a CIDR formatted string,
  /// for example `192.168.0.0/16`. The ranges should be disjoint.
  /// Only IPv4 is supported.
  final pulumi.Input<List<String>?>? remoteTrafficSelectors,

  /// URL of router resource to be used for dynamic routing.
  final pulumi.Input<String?>? router,

  /// Shared secret used to set the secure session between the Cloud VPN
  /// gateway and the peer VPN gateway.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? sharedSecret,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// Shared secret used to set the secure session between the Cloud VPN
  /// gateway and the peer VPN gateway.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `sharedSecret` or `sharedSecretWo` can only be set.
  final pulumi.Input<String?>? sharedSecretWo,

  /// Triggers update of `sharedSecretWo` write-only. Increment this value when an update to `sharedSecretWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? sharedSecretWoVersion,

  /// URL of the Target VPN gateway with which this VPN tunnel is
  /// associated.
  final pulumi.Input<String?>? targetVpnGateway,

  /// URL of the VPN gateway with which this VPN tunnel is associated.
  /// This must be used if a High Availability VPN gateway resource is created.
  /// This field must reference a `gcp.compute.HaVpnGateway` resource.
  final pulumi.Input<String?>? vpnGateway,

  /// The interface ID of the VPN gateway with which this VPN tunnel is associated.
  final pulumi.Input<int?>? vpnGatewayInterface,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cipherSuite':
          ?pulumi.Input.mapOptionalInputValue<
            VPNTunnelCipherSuite,
            Map<String, dynamic>
          >(cipherSuite, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'ikeVersion': ?ikeVersion,
      'labels': ?labels,
      'localTrafficSelectors': ?localTrafficSelectors,
      'name': ?name,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            VPNTunnelParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'peerExternalGateway': ?peerExternalGateway,
      'peerExternalGatewayInterface': ?peerExternalGatewayInterface,
      'peerGcpGateway': ?peerGcpGateway,
      'peerIp': ?peerIp,
      'project': ?project,
      'region': ?region,
      'remoteTrafficSelectors': ?remoteTrafficSelectors,
      'router': ?router,
      'sharedSecret': ?sharedSecret,
      'sharedSecretWo': ?sharedSecretWo,
      'sharedSecretWoVersion': ?sharedSecretWoVersion,
      'targetVpnGateway': ?targetVpnGateway,
      'vpnGateway': ?vpnGateway,
      'vpnGatewayInterface': ?vpnGatewayInterface,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cipherSuite: pulumi.decodeOptionalObjectInput(
        map['cipherSuite'],
        VPNTunnelCipherSuite.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ikeVersion: pulumi.decodeOptionalInput(
        map['ikeVersion'],
        pulumi.decodeInt,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      localTrafficSelectors: pulumi.decodeOptionalInput(
        map['localTrafficSelectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        VPNTunnelParams.fromMap,
      ),
      peerExternalGateway: pulumi.decodeOptionalInput(
        map['peerExternalGateway'],
        pulumi.decodeString,
      ),
      peerExternalGatewayInterface: pulumi.decodeOptionalInput(
        map['peerExternalGatewayInterface'],
        pulumi.decodeInt,
      ),
      peerGcpGateway: pulumi.decodeOptionalInput(
        map['peerGcpGateway'],
        pulumi.decodeString,
      ),
      peerIp: pulumi.decodeOptionalInput(map['peerIp'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteTrafficSelectors: pulumi.decodeOptionalInput(
        map['remoteTrafficSelectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      router: pulumi.decodeOptionalInput(map['router'], pulumi.decodeString),
      sharedSecret: pulumi.decodeOptionalInput(
        map['sharedSecret'],
        pulumi.decodeString,
      ),
      sharedSecretWo: pulumi.decodeOptionalInput(
        map['sharedSecretWo'],
        pulumi.decodeString,
      ),
      sharedSecretWoVersion: pulumi.decodeOptionalInput(
        map['sharedSecretWoVersion'],
        pulumi.decodeString,
      ),
      targetVpnGateway: pulumi.decodeOptionalInput(
        map['targetVpnGateway'],
        pulumi.decodeString,
      ),
      vpnGateway: pulumi.decodeOptionalInput(
        map['vpnGateway'],
        pulumi.decodeString,
      ),
      vpnGatewayInterface: pulumi.decodeOptionalInput(
        map['vpnGatewayInterface'],
        pulumi.decodeInt,
      ),
    );
  }
}
