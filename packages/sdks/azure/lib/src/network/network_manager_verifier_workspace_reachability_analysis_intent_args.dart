// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_verifier_workspace_reachability_analysis_intent_ip_traffic.dart';

/// {@template pulumi_network_network_manager_verifier_workspace_reachability_analysis_intent_network_manager_verifier_workspace_reachability_analysis_intent_args_doc}
/// The set of arguments for NetworkManagerVerifierWorkspaceReachabilityAnalysisIntent.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_verifier_workspace_reachability_analysis_intent_network_manager_verifier_workspace_reachability_analysis_intent_args_doc}
class const NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentArgs({
  /// The description of the resource. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? description,

  /// The ID of the destination resource. The value can be the ID of either Public internet, Cosmos DB, Storage Account, SQL Server, Virtual machines, or Subnet. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  required final pulumi.Input<String> destinationResourceId,

  /// An `ipTraffic` block as defined below. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  required final pulumi.Input<
    NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic
  >
  ipTraffic,

  /// The name which should be used for this Network Manager Verifier Workspace Reachability Analysis Intent. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the source resource. The value can be the ID of either Public internet, Virtual machines, or Subnet. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  required final pulumi.Input<String> sourceResourceId,

  /// The ID of the Network Manager Verifier Workspace. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  required final pulumi.Input<String> verifierWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationResourceId': destinationResourceId,
      'ipTraffic':
          pulumi.Input.mapInputValue<
            NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic,
            Map<String, dynamic>
          >(ipTraffic, (value) => value.toMap()),
      'name': ?name,
      'sourceResourceId': sourceResourceId,
      'verifierWorkspaceId': verifierWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationResourceId: pulumi.decodeInput(
        map['destinationResourceId'],
        pulumi.decodeString,
      ),
      ipTraffic: pulumi.decodeObjectInput(
        map['ipTraffic'],
        NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      verifierWorkspaceId: pulumi.decodeInput(
        map['verifierWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
