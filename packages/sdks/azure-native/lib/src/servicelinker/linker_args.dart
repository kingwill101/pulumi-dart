// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_info.dart';
import 'public_network_solution.dart';
import 'secret_store.dart';
import 'vnet_solution.dart';

/// {@template pulumi_servicelinker_linker_args_doc}
/// The set of arguments for Linker.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_linker_args_doc}
class const LinkerArgs({
  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<dynamic>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfo?>? configurationInfo,

  /// The name Linker resource.
  final pulumi.Input<String?>? linkerName,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolution?>? publicNetworkSolution,

  /// The fully qualified Azure Resource manager identifier of the resource to be connected.
  required final pulumi.Input<String> resourceUri,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStore?>? secretStore,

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
      'linkerName': ?linkerName,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolution,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'resourceUri': resourceUri,
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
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
      linkerName: pulumi.decodeOptionalInput(
        map['linkerName'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolution.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStore.fromMap,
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
