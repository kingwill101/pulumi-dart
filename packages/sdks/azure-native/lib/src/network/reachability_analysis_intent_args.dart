// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reachability_analysis_intent_properties.dart';

/// {@template pulumi_network_reachability_analysis_intent_args_doc}
/// The set of arguments for ReachabilityAnalysisIntent.
/// {@endtemplate}
/// {@macro pulumi_network_reachability_analysis_intent_args_doc}
class const ReachabilityAnalysisIntentArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Represents the Reachability Analysis Intent properties.
  required final pulumi.Input<ReachabilityAnalysisIntentProperties> properties,

  /// Reachability Analysis Intent name.
  final pulumi.Input<String?>? reachabilityAnalysisIntentName,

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
            ReachabilityAnalysisIntentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'reachabilityAnalysisIntentName': ?reachabilityAnalysisIntentName,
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
        ReachabilityAnalysisIntentProperties.fromMap,
      ),
      reachabilityAnalysisIntentName: pulumi.decodeOptionalInput(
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
