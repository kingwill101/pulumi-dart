// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_service_mesh_profile_certificate_authority.dart';

class const KubernetesClusterServiceMeshProfile({
  /// A `certificateAuthority` block as defined below. When this property is specified, `keyVaultSecretsProvider` is also required to be set. This configuration allows you to bring your own root certificate and keys for Istio CA in the Istio-based service mesh add-on for Azure Kubernetes Service.
  final pulumi.Input<KubernetesClusterServiceMeshProfileCertificateAuthority?>?
  certificateAuthority,

  /// Is Istio External Ingress Gateway enabled?
  ///
  /// &gt; **NOTE:** Currently only one Internal Ingress Gateway and one External Ingress Gateway are allowed per cluster
  final pulumi.Input<bool?>? externalIngressGatewayEnabled,

  /// Is Istio Internal Ingress Gateway enabled?
  final pulumi.Input<bool?>? internalIngressGatewayEnabled,

  /// The mode of the service mesh. Possible value is `Istio`.
  required final pulumi.Input<String> mode,

  /// Specify 1 or 2 Istio control plane revisions for managing minor upgrades using the canary upgrade process. For example, create the resource with `revisions` set to `["asm-1-27"]`, or leave it empty (the `revisions` will only be known after apply). To start the canary upgrade, change `revisions` to `["asm-1-27", "asm-1-28"]`. To roll back the canary upgrade, revert to `["asm-1-27"]`. To confirm the upgrade, change to `["asm-1-28"]`.
  ///
  /// &gt; **NOTE:** Upgrading to a new (canary) revision does not affect existing sidecar proxies. You need to apply the canary revision label to selected namespaces and restart pods with kubectl to inject the new sidecar proxy. [Learn more](https://istio.io/latest/docs/setup/upgrade/canary/#data-plane).
  required final pulumi.Input<List<String>> revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterServiceMeshProfileCertificateAuthority,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'externalIngressGatewayEnabled': ?externalIngressGatewayEnabled,
      'internalIngressGatewayEnabled': ?internalIngressGatewayEnabled,
      'mode': mode,
      'revisions': revisions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        KubernetesClusterServiceMeshProfileCertificateAuthority.fromMap,
      ),
      externalIngressGatewayEnabled: pulumi.decodeOptionalInput(
        map['externalIngressGatewayEnabled'],
        pulumi.decodeBool,
      ),
      internalIngressGatewayEnabled: pulumi.decodeOptionalInput(
        map['internalIngressGatewayEnabled'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      revisions: pulumi.decodeInput(
        map['revisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
