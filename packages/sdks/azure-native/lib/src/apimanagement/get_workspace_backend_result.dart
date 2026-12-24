// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_base_parameters_response_pool.dart';
import 'backend_circuit_breaker_response.dart';
import 'backend_credentials_contract_response.dart';
import 'backend_properties_response.dart';
import 'backend_proxy_contract_response.dart';
import 'backend_tls_properties_response.dart';

/// Result data returned by getWorkspaceBackend.
class const GetWorkspaceBackendResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Backend Circuit Breaker Configuration
  final BackendCircuitBreakerResponse? circuitBreaker,

  /// Backend Credentials Contract Properties
  final BackendCredentialsContractResponse? credentials,

  /// Backend Description.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,
  final BackendBaseParametersResponsePool? pool,

  /// Backend Properties contract
  final BackendPropertiesResponse? properties,

  /// Backend communication protocol. Required when backend type is 'Single'.
  final String? protocol,

  /// Backend gateway Contract Properties
  final BackendProxyContractResponse? proxy,

  /// Management Uri of the Resource in External System. This URL can be the Arm Resource Id of Logic Apps, Function Apps or API Apps.
  final String? resourceId,

  /// Backend Title.
  final String? title,

  /// Backend TLS Properties
  final BackendTlsPropertiesResponse? tls,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Runtime Url of the Backend. Required when backend type is 'Single'.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'circuitBreaker': ?circuitBreaker?.toMap(),
      'credentials': ?credentials?.toMap(),
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'pool': ?pool?.toMap(),
      'properties': ?properties?.toMap(),
      'protocol': ?protocol,
      'proxy': ?proxy?.toMap(),
      'resourceId': ?resourceId,
      'title': ?title,
      'tls': ?tls?.toMap(),
      'type': ?type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      circuitBreaker: pulumi.decodeNullableObject(
        map['circuitBreaker'],
        BackendCircuitBreakerResponse.fromMap,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        BackendCredentialsContractResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pool: pulumi.decodeNullableObject(
        map['pool'],
        BackendBaseParametersResponsePool.fromMap,
      ),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        BackendPropertiesResponse.fromMap,
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      proxy: pulumi.decodeNullableObject(
        map['proxy'],
        BackendProxyContractResponse.fromMap,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      tls: pulumi.decodeNullableObject(
        map['tls'],
        BackendTlsPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
