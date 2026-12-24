// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_network_configuration_vpc_config.dart';

class const AgentcoreBrowserNetworkConfiguration({
  /// Network mode for the browser. Valid values: `PUBLIC`, `VPC`.
  required final pulumi.Input<String> networkMode,

  /// VPC configuration when `networkMode` is `VPC`. See `vpcConfig` below.
  final pulumi.Input<AgentcoreBrowserNetworkConfigurationVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMode': networkMode,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserNetworkConfigurationVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMode: pulumi.decodeInput(map['networkMode'], pulumi.decodeString),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        AgentcoreBrowserNetworkConfigurationVpcConfig.fromMap,
      ),
    );
  }
}
