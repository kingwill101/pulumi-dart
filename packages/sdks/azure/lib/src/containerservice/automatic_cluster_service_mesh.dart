// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_cluster_service_mesh_certificate_authority.dart';

class const AutomaticClusterServiceMesh({
  /// A `certificateAuthority` block as defined below. This configuration allows you to bring your own root certificate and keys for Istio CA in the Istio-based service mesh add-on for Azure Kubernetes Service.
  final pulumi.Input<AutomaticClusterServiceMeshCertificateAuthority?>?
  certificateAuthority,

  /// Enables Istio External Ingress Gateway. Defaults to `false`.
  ///
  /// &gt; **Note:** Currently only one Internal Ingress Gateway and one External Ingress Gateway are allowed per cluster
  final pulumi.Input<bool?>? externalIngressGatewayEnabled,

  /// Enables Istio Internal Ingress Gateway. Defaults to `false`.
  final pulumi.Input<bool?>? internalIngressGatewayEnabled,

  /// The mechanism used to redirect application traffic to the Istio sidecar proxy. Possible values are `CNIChaining` and `InitContainers`. Defaults to `InitContainers`.
  final pulumi.Input<String?>? proxyRedirectMechanism,

  /// Specify `1` or `2` Istio control plane revisions for managing minor upgrades using the canary upgrade process. For example, create the resource with `revisions` set to `["asm-1-27"]`. To start the canary upgrade, change `revisions` to `["asm-1-27", "asm-1-28"]`. To roll back the canary upgrade, revert to `["asm-1-27"]`. To confirm the upgrade, change to `["asm-1-28"]`.
  ///
  /// &gt; **Note:** Upgrading to a new (canary) revision does not affect existing sidecar proxies. You need to apply the canary revision label to selected namespaces and restart pods with kubectl to inject the new sidecar proxy. [Learn more](https://istio.io/latest/docs/setup/upgrade/canary/#data-plane).
  required final pulumi.Input<List<String>> revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterServiceMeshCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'externalIngressGatewayEnabled': ?externalIngressGatewayEnabled,
      'internalIngressGatewayEnabled': ?internalIngressGatewayEnabled,
      'proxyRedirectMechanism': ?proxyRedirectMechanism,
      'revisions': revisions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        AutomaticClusterServiceMeshCertificateAuthority.fromMap,
      ),
      externalIngressGatewayEnabled: pulumi.decodeOptionalInput(
        map['externalIngressGatewayEnabled'],
        pulumi.decodeBool,
      ),
      internalIngressGatewayEnabled: pulumi.decodeOptionalInput(
        map['internalIngressGatewayEnabled'],
        pulumi.decodeBool,
      ),
      proxyRedirectMechanism: pulumi.decodeOptionalInput(
        map['proxyRedirectMechanism'],
        pulumi.decodeString,
      ),
      revisions: pulumi.decodeInput(
        map['revisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
