// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_base_parameters_pool.dart';
import 'backend_circuit_breaker.dart';
import 'backend_credentials_contract.dart';
import 'backend_properties.dart';
import 'backend_proxy_contract.dart';
import 'backend_tls_properties.dart';

/// {@template pulumi_apimanagement_workspace_backend_args_doc}
/// The set of arguments for WorkspaceBackend.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_backend_args_doc}
class const WorkspaceBackendArgs({
  /// Identifier of the Backend entity. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? backendId,

  /// Backend Circuit Breaker Configuration
  final pulumi.Input<BackendCircuitBreaker?>? circuitBreaker,

  /// Backend Credentials Contract Properties
  final pulumi.Input<BackendCredentialsContract?>? credentials,

  /// Backend Description.
  final pulumi.Input<String?>? description,
  final pulumi.Input<BackendBaseParametersPool?>? pool,

  /// Backend Properties contract
  final pulumi.Input<BackendProperties?>? properties,

  /// Backend communication protocol. Required when backend type is 'Single'.
  final pulumi.Input<dynamic>? protocol,

  /// Backend gateway Contract Properties
  final pulumi.Input<BackendProxyContract?>? proxy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Management Uri of the Resource in External System. This URL can be the Arm Resource Id of Logic Apps, Function Apps or API Apps.
  final pulumi.Input<String?>? resourceId,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Backend Title.
  final pulumi.Input<String?>? title,

  /// Backend TLS Properties
  final pulumi.Input<BackendTlsProperties?>? tls,

  /// Type of the backend. A backend can be either Single or Pool.
  final pulumi.Input<dynamic>? type,

  /// Runtime Url of the Backend. Required when backend type is 'Single'.
  final pulumi.Input<String?>? url,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendId': ?backendId,
      'circuitBreaker':
          ?pulumi.Input.mapOptionalInputValue<
            BackendCircuitBreaker,
            Map<String, dynamic>
          >(circuitBreaker, (value) => value.toMap()),
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            BackendCredentialsContract,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': ?description,
      'pool':
          ?pulumi.Input.mapOptionalInputValue<
            BackendBaseParametersPool,
            Map<String, dynamic>
          >(pool, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BackendProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protocol': ?protocol,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendProxyContract,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'serviceName': serviceName,
      'title': ?title,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            BackendTlsProperties,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
      'type': ?type,
      'url': ?url,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendId: pulumi.decodeOptionalInput(
        map['backendId'],
        pulumi.decodeString,
      ),
      circuitBreaker: pulumi.decodeOptionalObjectInput(
        map['circuitBreaker'],
        BackendCircuitBreaker.fromMap,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        BackendCredentialsContract.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      pool: pulumi.decodeOptionalObjectInput(
        map['pool'],
        BackendBaseParametersPool.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BackendProperties.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BackendProxyContract.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        BackendTlsProperties.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
