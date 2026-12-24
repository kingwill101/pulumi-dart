// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_ingress_application_gateway_ingress_application_gateway_identity.dart';

class const GetKubernetesClusterIngressApplicationGateway({
  /// The ID of the Application Gateway associated with the ingress controller deployed to this Kubernetes Cluster.
  required final pulumi.Input<String> effectiveGatewayId,

  /// The ID of the Application Gateway integrated with the ingress controller of this Kubernetes Cluster. This attribute is only set when gatewayId is specified when configuring the `ingressApplicationGateway` addon.
  required final pulumi.Input<String> gatewayId,
  required final pulumi.Input<String> gatewayName,

  /// An `ingressApplicationGatewayIdentity` block as defined below.
  required final pulumi.Input<
    List<
      GetKubernetesClusterIngressApplicationGatewayIngressApplicationGatewayIdentity
    >
  >
  ingressApplicationGatewayIdentities,

  /// The subnet CIDR used to create an Application Gateway, which in turn will be integrated with the ingress controller of this Kubernetes Cluster. This attribute is only set when `subnetCidr` is specified when configuring the `ingressApplicationGateway` addon.
  required final pulumi.Input<String> subnetCidr,

  /// The ID of the subnet on which to create an Application Gateway, which in turn will be integrated with the ingress controller of this Kubernetes Cluster. This attribute is only set when `subnetId` is specified when configuring the `ingressApplicationGateway` addon.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveGatewayId': effectiveGatewayId,
      'gatewayId': gatewayId,
      'gatewayName': gatewayName,
      'ingressApplicationGatewayIdentities':
          pulumi.Input.mapInputValue<
            List<
              GetKubernetesClusterIngressApplicationGatewayIngressApplicationGatewayIdentity
            >,
            List<Map<String, dynamic>>
          >(
            ingressApplicationGatewayIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterIngressApplicationGatewayIngressApplicationGatewayIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetCidr': subnetCidr,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveGatewayId: pulumi.decodeInput(
        map['effectiveGatewayId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      ingressApplicationGatewayIdentities: pulumi.decodeInput(
        map['ingressApplicationGatewayIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterIngressApplicationGatewayIngressApplicationGatewayIdentity
              .fromMap,
        ),
      ),
      subnetCidr: pulumi.decodeInput(map['subnetCidr'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
