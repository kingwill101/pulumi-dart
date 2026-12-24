// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_web_app_routing_web_app_routing_identity.dart';

class const KubernetesClusterWebAppRouting({
  /// Specifies the ingress type for the default `NginxIngressController` custom resource. The allowed values are `None`, `Internal`, `External` and `AnnotationControlled`. Defaults to `AnnotationControlled`.
  final pulumi.Input<String?>? defaultNginxController,

  /// Specifies the list of the DNS Zone IDs in which DNS entries are created for applications deployed to the cluster when Web App Routing is enabled. If not using Bring-Your-Own DNS zones this property should be set to an empty list.
  required final pulumi.Input<List<String>> dnsZoneIds,

  /// A `webAppRoutingIdentity` block is exported. The exported attributes are defined below.
  final pulumi.Input<
    List<KubernetesClusterWebAppRoutingWebAppRoutingIdentity>?
  >?
  webAppRoutingIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultNginxController': ?defaultNginxController,
      'dnsZoneIds': dnsZoneIds,
      'webAppRoutingIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesClusterWebAppRoutingWebAppRoutingIdentity>,
            List<Map<String, dynamic>>
          >(
            webAppRoutingIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterWebAppRoutingWebAppRoutingIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultNginxController: pulumi.decodeOptionalInput(
        map['defaultNginxController'],
        pulumi.decodeString,
      ),
      dnsZoneIds: pulumi.decodeInput(
        map['dnsZoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webAppRoutingIdentities: pulumi.decodeOptionalInput(
        map['webAppRoutingIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterWebAppRoutingWebAppRoutingIdentity.fromMap,
        ),
      ),
    );
  }
}
