// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'circuit_breaker_policy.dart';
import 'http_connection_pool.dart';
import 'http_retry_policy.dart';
import 'tcp_connection_pool.dart';
import 'tcp_retry_policy.dart';
import 'timeout_policy.dart';

/// {@template pulumi_app_app_resiliency_args_doc}
/// The set of arguments for AppResiliency.
/// {@endtemplate}
/// {@macro pulumi_app_app_resiliency_args_doc}
class const AppResiliencyArgs({
  /// Name of the Container App.
  required final pulumi.Input<String> appName,

  /// Policy that defines circuit breaker conditions
  final pulumi.Input<CircuitBreakerPolicy?>? circuitBreakerPolicy,

  /// Defines parameters for http connection pooling
  final pulumi.Input<HttpConnectionPool?>? httpConnectionPool,

  /// Policy that defines http request retry conditions
  final pulumi.Input<HttpRetryPolicy?>? httpRetryPolicy,

  /// Name of the resiliency policy.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Defines parameters for tcp connection pooling
  final pulumi.Input<TcpConnectionPool?>? tcpConnectionPool,

  /// Policy that defines tcp request retry conditions
  final pulumi.Input<TcpRetryPolicy?>? tcpRetryPolicy,

  /// Policy to set request timeouts
  final pulumi.Input<TimeoutPolicy?>? timeoutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'circuitBreakerPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            CircuitBreakerPolicy,
            Map<String, dynamic>
          >(circuitBreakerPolicy, (value) => value.toMap()),
      'httpConnectionPool':
          ?pulumi.Input.mapOptionalInputValue<
            HttpConnectionPool,
            Map<String, dynamic>
          >(httpConnectionPool, (value) => value.toMap()),
      'httpRetryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRetryPolicy,
            Map<String, dynamic>
          >(httpRetryPolicy, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tcpConnectionPool':
          ?pulumi.Input.mapOptionalInputValue<
            TcpConnectionPool,
            Map<String, dynamic>
          >(tcpConnectionPool, (value) => value.toMap()),
      'tcpRetryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TcpRetryPolicy,
            Map<String, dynamic>
          >(tcpRetryPolicy, (value) => value.toMap()),
      'timeoutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TimeoutPolicy,
            Map<String, dynamic>
          >(timeoutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      circuitBreakerPolicy: pulumi.decodeOptionalObjectInput(
        map['circuitBreakerPolicy'],
        CircuitBreakerPolicy.fromMap,
      ),
      httpConnectionPool: pulumi.decodeOptionalObjectInput(
        map['httpConnectionPool'],
        HttpConnectionPool.fromMap,
      ),
      httpRetryPolicy: pulumi.decodeOptionalObjectInput(
        map['httpRetryPolicy'],
        HttpRetryPolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tcpConnectionPool: pulumi.decodeOptionalObjectInput(
        map['tcpConnectionPool'],
        TcpConnectionPool.fromMap,
      ),
      tcpRetryPolicy: pulumi.decodeOptionalObjectInput(
        map['tcpRetryPolicy'],
        TcpRetryPolicy.fromMap,
      ),
      timeoutPolicy: pulumi.decodeOptionalObjectInput(
        map['timeoutPolicy'],
        TimeoutPolicy.fromMap,
      ),
    );
  }
}
