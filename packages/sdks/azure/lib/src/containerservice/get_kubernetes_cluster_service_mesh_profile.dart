// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_service_mesh_profile_certificate_authority.dart';

class const GetKubernetesClusterServiceMeshProfile({
  /// A `certificateAuthority` block as documented below.
  required final pulumi.Input<
    List<GetKubernetesClusterServiceMeshProfileCertificateAuthority>
  >
  certificateAuthorities,

  /// Is Istio External Ingress Gateway enabled?
  required final pulumi.Input<bool> externalIngressGatewayEnabled,

  /// Is Istio Internal Ingress Gateway enabled?
  required final pulumi.Input<bool> internalIngressGatewayEnabled,

  /// The mode of the service mesh.
  required final pulumi.Input<String> mode,

  /// List of revisions of the Istio control plane. When an upgrade is not in progress, this holds one value. When canary upgrade is in progress, this can only hold two consecutive values. Learn More.
  required final pulumi.Input<List<String>> revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorities':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterServiceMeshProfileCertificateAuthority>,
            List<Map<String, dynamic>>
          >(
            certificateAuthorities,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterServiceMeshProfileCertificateAuthority,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalIngressGatewayEnabled': externalIngressGatewayEnabled,
      'internalIngressGatewayEnabled': internalIngressGatewayEnabled,
      'mode': mode,
      'revisions': revisions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorities: pulumi.decodeInput(
        map['certificateAuthorities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterServiceMeshProfileCertificateAuthority.fromMap,
        ),
      ),
      externalIngressGatewayEnabled: pulumi.decodeInput(
        map['externalIngressGatewayEnabled'],
        pulumi.decodeBool,
      ),
      internalIngressGatewayEnabled: pulumi.decodeInput(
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
