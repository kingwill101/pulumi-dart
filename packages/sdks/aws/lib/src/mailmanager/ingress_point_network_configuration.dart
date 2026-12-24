// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_point_network_configuration_private_network_configuration.dart';
import 'ingress_point_network_configuration_public_network_configuration.dart';

class const IngressPointNetworkConfiguration({
  /// Configuration for a private ingress point that uses a VPC endpoint. See `privateNetworkConfiguration` Block for details.
  final pulumi.Input<
    IngressPointNetworkConfigurationPrivateNetworkConfiguration?
  >?
  privateNetworkConfiguration,

  /// Configuration for a public ingress point. See `publicNetworkConfiguration` Block for details.
  final pulumi.Input<
    IngressPointNetworkConfigurationPublicNetworkConfiguration?
  >?
  publicNetworkConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointNetworkConfigurationPrivateNetworkConfiguration,
            Map<String, dynamic>
          >(privateNetworkConfiguration, (value) => value.toMap()),
      'publicNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointNetworkConfigurationPublicNetworkConfiguration,
            Map<String, dynamic>
          >(publicNetworkConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateNetworkConfiguration'],
        IngressPointNetworkConfigurationPrivateNetworkConfiguration.fromMap,
      ),
      publicNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['publicNetworkConfiguration'],
        IngressPointNetworkConfigurationPublicNetworkConfiguration.fromMap,
      ),
    );
  }
}
