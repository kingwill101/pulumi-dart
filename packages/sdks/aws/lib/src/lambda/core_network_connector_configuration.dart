// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'core_network_connector_configuration_vpc_egress_configuration.dart';

class const CoreNetworkConnectorConfiguration({
  /// Configuration for routing egress traffic through a VPC. See `vpcEgressConfiguration` Block below.
  final pulumi.Input<CoreNetworkConnectorConfigurationVpcEgressConfiguration?>?
  vpcEgressConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcEgressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CoreNetworkConnectorConfigurationVpcEgressConfiguration,
            Map<String, dynamic>
          >(vpcEgressConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcEgressConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcEgressConfiguration'],
        CoreNetworkConnectorConfigurationVpcEgressConfiguration.fromMap,
      ),
    );
  }
}
