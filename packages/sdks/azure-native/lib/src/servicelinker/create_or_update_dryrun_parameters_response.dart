// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_info_response.dart';
import 'public_network_solution_response.dart';
import 'secret_store_response.dart';
import 'vnet_solution_response.dart';

/// The dryrun parameters for creation or update a linker
class const CreateOrUpdateDryrunParametersResponse({
  /// The name of action for you dryrun job.
  /// Expected value is 'createOrUpdate'.
  required final pulumi.Input<String> actionName,

  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<String?>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfoResponse?>? configurationInfo,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolutionResponse?>? publicNetworkSolution,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStoreResponse?>? secretStore,

  /// The target service properties
  final pulumi.Input<dynamic>? targetService,

  /// The VNet solution.
  final pulumi.Input<VNetSolutionResponse?>? vNetSolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'authInfo': ?authInfo,
      'clientType': ?clientType,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationInfoResponse,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolutionResponse,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreResponse,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'targetService': ?targetService,
      'vNetSolution':
          ?pulumi.Input.mapOptionalInputValue<
            VNetSolutionResponse,
            Map<String, dynamic>
          >(vNetSolution, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      authInfo: pulumi.decodeOptionalInput(map['authInfo'], (value) => value),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfoResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolutionResponse.fromMap,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStoreResponse.fromMap,
      ),
      targetService: pulumi.decodeOptionalInput(
        map['targetService'],
        (value) => value,
      ),
      vNetSolution: pulumi.decodeOptionalObjectInput(
        map['vNetSolution'],
        VNetSolutionResponse.fromMap,
      ),
    );
  }
}
