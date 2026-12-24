// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'circuit_breaker_policy_response.dart';
import 'http_connection_pool_response.dart';
import 'http_retry_policy_response.dart';
import 'system_data_response.dart';
import 'tcp_connection_pool_response.dart';
import 'tcp_retry_policy_response.dart';
import 'timeout_policy_response.dart';

/// Result data returned by getAppResiliency.
class const GetAppResiliencyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Policy that defines circuit breaker conditions
  final CircuitBreakerPolicyResponse? circuitBreakerPolicy,

  /// Defines parameters for http connection pooling
  final HttpConnectionPoolResponse? httpConnectionPool,

  /// Policy that defines http request retry conditions
  final HttpRetryPolicyResponse? httpRetryPolicy,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Defines parameters for tcp connection pooling
  final TcpConnectionPoolResponse? tcpConnectionPool,

  /// Policy that defines tcp request retry conditions
  final TcpRetryPolicyResponse? tcpRetryPolicy,

  /// Policy to set request timeouts
  final TimeoutPolicyResponse? timeoutPolicy,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'circuitBreakerPolicy': ?circuitBreakerPolicy?.toMap(),
      'httpConnectionPool': ?httpConnectionPool?.toMap(),
      'httpRetryPolicy': ?httpRetryPolicy?.toMap(),
      'id': ?id,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tcpConnectionPool': ?tcpConnectionPool?.toMap(),
      'tcpRetryPolicy': ?tcpRetryPolicy?.toMap(),
      'timeoutPolicy': ?timeoutPolicy?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      circuitBreakerPolicy: pulumi.decodeNullableObject(
        map['circuitBreakerPolicy'],
        CircuitBreakerPolicyResponse.fromMap,
      ),
      httpConnectionPool: pulumi.decodeNullableObject(
        map['httpConnectionPool'],
        HttpConnectionPoolResponse.fromMap,
      ),
      httpRetryPolicy: pulumi.decodeNullableObject(
        map['httpRetryPolicy'],
        HttpRetryPolicyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tcpConnectionPool: pulumi.decodeNullableObject(
        map['tcpConnectionPool'],
        TcpConnectionPoolResponse.fromMap,
      ),
      tcpRetryPolicy: pulumi.decodeNullableObject(
        map['tcpRetryPolicy'],
        TcpRetryPolicyResponse.fromMap,
      ),
      timeoutPolicy: pulumi.decodeNullableObject(
        map['timeoutPolicy'],
        TimeoutPolicyResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
