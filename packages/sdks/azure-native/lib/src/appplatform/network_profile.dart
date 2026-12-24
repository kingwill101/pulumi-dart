// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_config.dart';

/// Service network profile payload
class const NetworkProfile({
  /// Name of the resource group containing network resources for customer apps in Azure Spring Apps
  final pulumi.Input<String?>? appNetworkResourceGroup,

  /// Fully qualified resource Id of the subnet to host customer apps in Azure Spring Apps
  final pulumi.Input<String?>? appSubnetId,

  /// Ingress configuration payload for Azure Spring Apps resource.
  final pulumi.Input<IngressConfig?>? ingressConfig,

  /// The egress traffic type of Azure Spring Apps VNet instances.
  final pulumi.Input<String?>? outboundType,

  /// Azure Spring Apps service reserved CIDR
  final pulumi.Input<String?>? serviceCidr,

  /// Name of the resource group containing network resources of Azure Spring Apps Service Runtime
  final pulumi.Input<String?>? serviceRuntimeNetworkResourceGroup,

  /// Fully qualified resource Id of the subnet to host Azure Spring Apps Service Runtime
  final pulumi.Input<String?>? serviceRuntimeSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appNetworkResourceGroup': ?appNetworkResourceGroup,
      'appSubnetId': ?appSubnetId,
      'ingressConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IngressConfig,
            Map<String, dynamic>
          >(ingressConfig, (value) => value.toMap()),
      'outboundType': ?outboundType,
      'serviceCidr': ?serviceCidr,
      'serviceRuntimeNetworkResourceGroup': ?serviceRuntimeNetworkResourceGroup,
      'serviceRuntimeSubnetId': ?serviceRuntimeSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appNetworkResourceGroup: pulumi.decodeOptionalInput(
        map['appNetworkResourceGroup'],
        pulumi.decodeString,
      ),
      appSubnetId: pulumi.decodeOptionalInput(
        map['appSubnetId'],
        pulumi.decodeString,
      ),
      ingressConfig: pulumi.decodeOptionalObjectInput(
        map['ingressConfig'],
        IngressConfig.fromMap,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      serviceCidr: pulumi.decodeOptionalInput(
        map['serviceCidr'],
        pulumi.decodeString,
      ),
      serviceRuntimeNetworkResourceGroup: pulumi.decodeOptionalInput(
        map['serviceRuntimeNetworkResourceGroup'],
        pulumi.decodeString,
      ),
      serviceRuntimeSubnetId: pulumi.decodeOptionalInput(
        map['serviceRuntimeSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
