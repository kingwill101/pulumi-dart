// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_interceptor_configuration_interceptor_lambda.dart';

class const AgentcoreGatewayInterceptorConfigurationInterceptor({
  /// Lambda function configuration for the interceptor. See `lambda` below.
  final pulumi.Input<
    AgentcoreGatewayInterceptorConfigurationInterceptorLambda?
  >?
  lambda,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambda':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayInterceptorConfigurationInterceptorLambda,
            Map<String, dynamic>
          >(lambda, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambda: pulumi.decodeOptionalObjectInput(
        map['lambda'],
        AgentcoreGatewayInterceptorConfigurationInterceptorLambda.fromMap,
      ),
    );
  }
}
