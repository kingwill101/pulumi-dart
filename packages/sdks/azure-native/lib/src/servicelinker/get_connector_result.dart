// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_info_response.dart';
import 'public_network_solution_response.dart';
import 'secret_store_response.dart';
import 'system_data_response.dart';
import 'vnet_solution_response.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The authentication type.
  final dynamic authInfo,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The application client type
  final String? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final ConfigurationInfoResponse? configurationInfo,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The provisioning state.
  final String? provisioningState,

  /// The network solution.
  final PublicNetworkSolutionResponse? publicNetworkSolution,

  /// connection scope in source service.
  final String? scope,

  /// An option to store secret value in secure place
  final SecretStoreResponse? secretStore,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The target service properties
  final dynamic targetService,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The VNet solution.
  final VNetSolutionResponse? vNetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authInfo': ?authInfo,
      'azureApiVersion': ?azureApiVersion,
      'clientType': ?clientType,
      'configurationInfo': ?configurationInfo?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publicNetworkSolution': ?publicNetworkSolution?.toMap(),
      'scope': ?scope,
      'secretStore': ?secretStore?.toMap(),
      'systemData': ?systemData?.toMap(),
      'targetService': ?targetService,
      'type': ?type,
      'vNetSolution': ?vNetSolution?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authInfo: pulumi.decodeOptional(map['authInfo'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientType: pulumi.decodeOptional(map['clientType'], pulumi.decodeString),
      configurationInfo: pulumi.decodeNullableObject(
        map['configurationInfo'],
        ConfigurationInfoResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeNullableObject(
        map['publicNetworkSolution'],
        PublicNetworkSolutionResponse.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeNullableObject(
        map['secretStore'],
        SecretStoreResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetService: pulumi.decodeOptional(
        map['targetService'],
        (value) => value,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vNetSolution: pulumi.decodeNullableObject(
        map['vNetSolution'],
        VNetSolutionResponse.fromMap,
      ),
    );
  }
}
