// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_code_interpreter_network_configuration_vpc_config.dart';

class const AgentcoreCodeInterpreterNetworkConfiguration({
  /// Network mode for the code interpreter. Valid values: `PUBLIC`, `SANDBOX`, `VPC`.
  required final pulumi.Input<String> networkMode,

  /// VPC configuration. See `vpcConfig` below.
  final pulumi.Input<AgentcoreCodeInterpreterNetworkConfigurationVpcConfig?>?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMode': networkMode,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreCodeInterpreterNetworkConfigurationVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMode: pulumi.decodeInput(map['networkMode'], pulumi.decodeString),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        AgentcoreCodeInterpreterNetworkConfigurationVpcConfig.fromMap,
      ),
    );
  }
}
