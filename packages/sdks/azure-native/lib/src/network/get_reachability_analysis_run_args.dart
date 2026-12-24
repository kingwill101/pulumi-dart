// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_reachability_analysis_run_args_doc}
/// Arguments for getReachabilityAnalysisRun.
/// {@endtemplate}
/// {@macro pulumi_network_get_reachability_analysis_run_args_doc}
class const GetReachabilityAnalysisRunArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Reachability Analysis Run name.
  required final pulumi.Input<String> reachabilityAnalysisRunName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Workspace name.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'reachabilityAnalysisRunName': reachabilityAnalysisRunName,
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
      reachabilityAnalysisRunName: pulumi.decodeInput(
        map['reachabilityAnalysisRunName'],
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
