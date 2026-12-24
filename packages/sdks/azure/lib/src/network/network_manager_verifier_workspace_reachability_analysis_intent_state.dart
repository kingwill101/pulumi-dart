// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_verifier_workspace_reachability_analysis_intent_ip_traffic.dart';

/// Input properties used for looking up and filtering NetworkManagerVerifierWorkspaceReachabilityAnalysisIntent resources.
class const NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentState({
  /// The description of the resource. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? description,

  /// The ID of the destination resource. The value can be the ID of either Public internet, Cosmos DB, Storage Account, SQL Server, Virtual machines, or Subnet. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? destinationResourceId,

  /// An `ipTraffic` block as defined below. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<
    NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic?
  >?
  ipTraffic,

  /// The name which should be used for this Network Manager Verifier Workspace Reachability Analysis Intent. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the source resource. The value can be the ID of either Public internet, Virtual machines, or Subnet. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? sourceResourceId,

  /// The ID of the Network Manager Verifier Workspace. Changing this forces a new Network Manager Verifier Workspace Reachability Analysis Intent to be created.
  final pulumi.Input<String?>? verifierWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'destinationResourceId': ?destinationResourceId,
      'ipTraffic':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic,
            Map<String, dynamic>
          >(ipTraffic, (value) => value.toMap()),
      'name': ?name,
      'sourceResourceId': ?sourceResourceId,
      'verifierWorkspaceId': ?verifierWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationResourceId: pulumi.decodeOptionalInput(
        map['destinationResourceId'],
        pulumi.decodeString,
      ),
      ipTraffic: pulumi.decodeOptionalObjectInput(
        map['ipTraffic'],
        NetworkManagerVerifierWorkspaceReachabilityAnalysisIntentIpTraffic
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      verifierWorkspaceId: pulumi.decodeOptionalInput(
        map['verifierWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
