// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_circuit_breaker_rule.dart';
import 'backend_credentials.dart';
import 'backend_proxy.dart';
import 'backend_service_fabric_cluster.dart';
import 'backend_tls.dart';

/// {@template pulumi_apimanagement_backend_backend_args_doc}
/// The set of arguments for Backend.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_backend_backend_args_doc}
class const BackendArgs({
  /// The Name of the API Management Service where this backend should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// A `circuitBreakerRule` block as documented below.
  final pulumi.Input<BackendCircuitBreakerRule?>? circuitBreakerRule,

  /// A `credentials` block as documented below.
  final pulumi.Input<BackendCredentials?>? credentials,

  /// The description of the backend.
  final pulumi.Input<String?>? description,

  /// The name of the API Management backend. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The protocol used by the backend host. Possible values are `http` or `soap`.
  required final pulumi.Input<String> protocol,

  /// A `proxy` block as documented below.
  final pulumi.Input<BackendProxy?>? proxy,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The management URI of the backend host in an external system. This URI can be the ARM Resource ID of Logic Apps, Function Apps or API Apps, or the management endpoint of a Service Fabric cluster.
  final pulumi.Input<String?>? resourceId,

  /// A `serviceFabricCluster` block as documented below.
  final pulumi.Input<BackendServiceFabricCluster?>? serviceFabricCluster,

  /// The title of the backend.
  final pulumi.Input<String?>? title,

  /// A `tls` block as documented below.
  final pulumi.Input<BackendTls?>? tls,

  /// The backend host URL should be specified in the format `"https://backend.com/api"`, avoiding trailing slashes (/) to minimize misconfiguration risks. Azure API Management instance will append the backend resource name to this URL. This URL typically serves as the `base-url` in the [`set-backend-service`](https://learn.microsoft.com/azure/api-management/set-backend-service-policy) policy, enabling seamless transitions from frontend to backend.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'circuitBreakerRule':
          ?pulumi.Input.mapOptionalInputValue<
            BackendCircuitBreakerRule,
            Map<String, dynamic>
          >(circuitBreakerRule, (value) => value.toMap()),
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            BackendCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'protocol': protocol,
      'proxy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendProxy,
            Map<String, dynamic>
          >(proxy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'serviceFabricCluster':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceFabricCluster,
            Map<String, dynamic>
          >(serviceFabricCluster, (value) => value.toMap()),
      'title': ?title,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<BackendTls, Map<String, dynamic>>(
            tls,
            (value) => value.toMap(),
          ),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      circuitBreakerRule: pulumi.decodeOptionalObjectInput(
        map['circuitBreakerRule'],
        BackendCircuitBreakerRule.fromMap,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        BackendCredentials.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxy: pulumi.decodeOptionalObjectInput(
        map['proxy'],
        BackendProxy.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      serviceFabricCluster: pulumi.decodeOptionalObjectInput(
        map['serviceFabricCluster'],
        BackendServiceFabricCluster.fromMap,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      tls: pulumi.decodeOptionalObjectInput(map['tls'], BackendTls.fromMap),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
