// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_config_response.dart';
import 'network_profile_response_outbound_ips.dart';
import 'required_traffic_response.dart';

/// Service network profile payload
class const NetworkProfileResponse({
  /// Name of the resource group containing network resources for customer apps in Azure Spring Apps
  final pulumi.Input<String?>? appNetworkResourceGroup,

  /// Fully qualified resource Id of the subnet to host customer apps in Azure Spring Apps
  final pulumi.Input<String?>? appSubnetId,

  /// Ingress configuration payload for Azure Spring Apps resource.
  final pulumi.Input<IngressConfigResponse?>? ingressConfig,

  /// Desired outbound IP resources for Azure Spring Apps resource.
  required final pulumi.Input<NetworkProfileResponseOutboundIPs> outboundIPs,

  /// The egress traffic type of Azure Spring Apps VNet instances.
  final pulumi.Input<String?>? outboundType,

  /// Required inbound or outbound traffics for Azure Spring Apps resource.
  required final pulumi.Input<List<RequiredTrafficResponse>> requiredTraffics,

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
            IngressConfigResponse,
            Map<String, dynamic>
          >(ingressConfig, (value) => value.toMap()),
      'outboundIPs':
          pulumi.Input.mapInputValue<
            NetworkProfileResponseOutboundIPs,
            Map<String, dynamic>
          >(outboundIPs, (value) => value.toMap()),
      'outboundType': ?outboundType,
      'requiredTraffics':
          pulumi.Input.mapInputValue<
            List<RequiredTrafficResponse>,
            List<Map<String, dynamic>>
          >(
            requiredTraffics,
            (value) =>
                pulumi.Input.encodeList<
                  RequiredTrafficResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        IngressConfigResponse.fromMap,
      ),
      outboundIPs: pulumi.decodeObjectInput(
        map['outboundIPs'],
        NetworkProfileResponseOutboundIPs.fromMap,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      requiredTraffics: pulumi.decodeInput(
        map['requiredTraffics'],
        (value) =>
            pulumi.decodeObjectList(value, RequiredTrafficResponse.fromMap),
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
