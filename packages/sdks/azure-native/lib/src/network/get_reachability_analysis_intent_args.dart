// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_reachability_analysis_intent_args_doc}
/// Arguments for getReachabilityAnalysisIntent.
/// {@endtemplate}
/// {@macro pulumi_network_get_reachability_analysis_intent_args_doc}
class const GetReachabilityAnalysisIntentArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Reachability Analysis Intent name.
  required final pulumi.Input<String> reachabilityAnalysisIntentName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Workspace name.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'reachabilityAnalysisIntentName': reachabilityAnalysisIntentName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      reachabilityAnalysisIntentName: pulumi.decodeInput(
        map['reachabilityAnalysisIntentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
