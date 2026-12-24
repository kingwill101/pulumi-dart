// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_info.dart';
import 'public_network_solution.dart';
import 'secret_store.dart';
import 'vnet_solution.dart';

/// {@template pulumi_servicelinker_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_connector_args_doc}
class const ConnectorArgs({
  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<dynamic>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfo?>? configurationInfo,

  /// The name of resource.
  final pulumi.Input<String?>? connectorName,

  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolution?>? publicNetworkSolution,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStore?>? secretStore,

  /// The ID of the target subscription.
  final pulumi.Input<String?>? subscriptionId,

  /// The target service properties
  final pulumi.Input<dynamic>? targetService,

  /// The VNet solution.
  final pulumi.Input<VNetSolution?>? vNetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authInfo': ?authInfo,
      'clientType': ?clientType,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationInfo,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'connectorName': ?connectorName,
      'location': location,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolution,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
      'targetService': ?targetService,
      'vNetSolution':
          ?pulumi.Input.mapOptionalInputValue<
            VNetSolution,
            Map<String, dynamic>
          >(vNetSolution, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authInfo: pulumi.decodeOptionalInput(map['authInfo'], (value) => value),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        (value) => value,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfo.fromMap,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolution.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStore.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      targetService: pulumi.decodeOptionalInput(
        map['targetService'],
        (value) => value,
      ),
      vNetSolution: pulumi.decodeOptionalObjectInput(
        map['vNetSolution'],
        VNetSolution.fromMap,
      ),
    );
  }
}
