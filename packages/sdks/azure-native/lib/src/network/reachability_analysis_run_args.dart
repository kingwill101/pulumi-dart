// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reachability_analysis_run_properties.dart';

/// {@template pulumi_network_reachability_analysis_run_args_doc}
/// The set of arguments for ReachabilityAnalysisRun.
/// {@endtemplate}
/// {@macro pulumi_network_reachability_analysis_run_args_doc}
class const ReachabilityAnalysisRunArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Represents the Reachability Analysis Run properties.
  required final pulumi.Input<ReachabilityAnalysisRunProperties> properties,

  /// Reachability Analysis Run name.
  final pulumi.Input<String?>? reachabilityAnalysisRunName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Workspace name.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'properties':
          pulumi.Input.mapInputValue<
            ReachabilityAnalysisRunProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'reachabilityAnalysisRunName': ?reachabilityAnalysisRunName,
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
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ReachabilityAnalysisRunProperties.fromMap,
      ),
      reachabilityAnalysisRunName: pulumi.decodeOptionalInput(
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
