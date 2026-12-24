// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_interceptor_configuration_input_configuration.dart';
import 'agentcore_gateway_interceptor_configuration_interceptor.dart';

class const AgentcoreGatewayInterceptorConfiguration({
  /// Input configuration for the interceptor. See `inputConfiguration` below.
  final pulumi.Input<
    AgentcoreGatewayInterceptorConfigurationInputConfiguration?
  >?
  inputConfiguration,

  /// Set of interception points. Valid values: `REQUEST`, `RESPONSE`.
  required final pulumi.Input<List<String>> interceptionPoints,

  /// Interceptor infrastructure configuration. See `interceptor` below.
  final pulumi.Input<AgentcoreGatewayInterceptorConfigurationInterceptor?>?
  interceptor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayInterceptorConfigurationInputConfiguration,
            Map<String, dynamic>
          >(inputConfiguration, (value) => value.toMap()),
      'interceptionPoints': interceptionPoints,
      'interceptor':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayInterceptorConfigurationInterceptor,
            Map<String, dynamic>
          >(interceptor, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputConfiguration: pulumi.decodeOptionalObjectInput(
        map['inputConfiguration'],
        AgentcoreGatewayInterceptorConfigurationInputConfiguration.fromMap,
      ),
      interceptionPoints: pulumi.decodeInput(
        map['interceptionPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interceptor: pulumi.decodeOptionalObjectInput(
        map['interceptor'],
        AgentcoreGatewayInterceptorConfigurationInterceptor.fromMap,
      ),
    );
  }
}
